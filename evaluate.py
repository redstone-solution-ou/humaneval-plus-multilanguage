"""Run the tests of HumanEval+ in 27 languages on candidate code, in the sandbox image.

    python evaluate.py prompts > prompts.jsonl
    python evaluate.py score replies.jsonl --out results.jsonl
    python evaluate.py score --reference --out reference.jsonl

The command "prompts" writes one JSON line for each item: its id (<language>/HumanEval_<n>) and its prompt. The
command "score" reads one JSON line for each item: the id, and the code ("code") or the reply of a model ("reply").
The code of a reply is the last closed code block after the last </think> (extract_code). --reference scores the
solutions of the data set, and --first-solutions the first solutions of Claude Opus 5.6.

Each item runs in a new container of the sandbox image, with no network. The sandbox program
(sandbox/sandbox_main.py) copies the tests, writes a new random token into their "ok N" lines, copies the
candidate, builds the tests and runs them. An item passes when the run exits with 0, prints no failure line
("case N:"), and prints "ok N" with the token for each case of the tests and for no other N (judge).
"""
import argparse
import hashlib
import json
import re
import secrets
import subprocess
import sys
import uuid
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

DATA = Path(__file__).resolve().parent / "data"
IMAGE = "humaneval-plus-multilanguage"
LANGUAGES = {
    "python": ("Python", "python"), "javascript": ("JavaScript", "javascript"),
    "typescript": ("TypeScript", "typescript"), "java": ("Java", "java"), "csharp": ("C#", "csharp"),
    "c": ("C", "c"), "cpp": ("C++", "cpp"), "cpp26": ("C++26", "cpp"), "rust": ("Rust", "rust"),
    "haskell": ("Haskell", "haskell"), "ocaml": ("OCaml", "ocaml"), "fsharp": ("F#", "fsharp"),
    "clojure": ("Clojure", "clojure"), "scala": ("Scala", "scala"), "go": ("Go", "go"), "kotlin": ("Kotlin", "kotlin"),
    "php": ("PHP", "php"), "ruby": ("Ruby", "ruby"), "elixir": ("Elixir", "elixir"), "julia": ("Julia", "julia"),
    "r": ("R", "r"), "octave": ("MATLAB/Octave", "matlab"), "lua": ("Lua", "lua"), "perl": ("Perl", "perl"),
    "bash": ("Bash", "bash"), "swift": ("Swift", "swift"), "erlang": ("Erlang", "erlang"),
}
MEMORY_MB = dict.fromkeys(("python", "c", "cpp", "cpp26", "rust", "php", "ruby", "r", "lua", "perl", "bash"), 4096)
INSTRUCTION = ("Complete the {title} code below. Keep the signature, replace the body of the function with a correct "
               "implementation, and use only the standard library. Give the complete file in one code block.")
CASE_PATTERN = r"\bcase (\d+):"
OK_PLACEHOLDER = "HEP_OK_TOKEN"
OK_SOURCE = re.compile(r"\bok (\d{1,9}) " + OK_PLACEHOLDER + r"\b")
OPENING_FENCE = re.compile(r"(`{3,})[^`\n]*$")
CLOSING_FENCE = re.compile(r" {0,3}(`{3,})[ \t]*")
DOC_STRING_QUOTES = '"""'
DOC_STRING_LANGUAGES = ("julia", "erlang")
COPY_TIMEOUT, BUILD_TIMEOUT, RUN_TIMEOUT, HOST_MARGIN = 60, 600, 300, 120
TMPFS = "4g"
OUTPUT_CHARS = 4000
SHOWN = 10


class SandboxError(Exception):
    """The sandbox gave no valid reply: the item has no result."""


def problem_number(problem: str) -> int:
    return int(problem.rsplit("_", 1)[1])


def problems() -> list[str]:
    manifest = json.loads((DATA / "cases" / "manifest.json").read_text(encoding="utf-8"))
    return sorted((Path(name).stem for name in manifest["files"]), key=problem_number)


def item_ids(languages=None, numbers=None) -> list[str]:
    """The ids in the order of the problems, and in the order of LANGUAGES for each problem."""
    return [f"{language}/{problem}" for problem in problems()
            if numbers is None or problem_number(problem) in numbers
            for language in LANGUAGES if languages is None or language in languages]


def read_meta(item_id: str) -> dict:
    return json.loads((DATA / item_id / "meta.json").read_text(encoding="utf-8"))


def build_prompt(item_id: str) -> str:
    title, fence = LANGUAGES[item_id.split("/")[0]]
    question = (DATA / item_id / read_meta(item_id)["question"]).read_text(encoding="utf-8")
    return f"{INSTRUCTION.format(title=title)}\n\n```{fence}\n{question.rstrip()}\n```\n"


def closes(line: str, ticks: int, lines: list[str], doc_strings: bool) -> bool:
    fence = CLOSING_FENCE.fullmatch(line.rstrip("\r\n"))
    if not fence or len(fence.group(1)) < ticks:
        return False
    return not doc_strings or sum(text.count(DOC_STRING_QUOTES) for text in lines) % 2 == 0


def code_blocks(text: str, doc_strings: bool = False) -> tuple[list[str], str | None]:
    """The closed code blocks of the text, and the block with no closing fence at the end of the text, or None."""
    blocks, ticks, lines = [], 0, []
    for line in (text if text.endswith("\n") else text + "\n").splitlines(keepends=True):
        if not ticks:
            opening = OPENING_FENCE.search(line.rstrip("\r\n"))
            ticks, lines = (len(opening.group(1)) if opening else 0), []
        elif closes(line, ticks, lines, doc_strings):
            blocks.append("".join(lines))
            ticks = 0
        else:
            lines.append(line)
    return blocks, "".join(lines) if ticks else None


def extract_code(text: str, language: str | None = None) -> str | None:
    """The last closed code block after the last </think>, else a block with no closing fence at the end of the text.
    A block opens at a line that ends with 3 backticks or more and an optional info string. It closes at a line of
    as many backticks or more, with 3 spaces before them at most. In Julia and Erlang, a fence line in a
    triple-quoted string stays in the code."""
    blocks, open_block = code_blocks(text.split("</think>")[-1], language in DOC_STRING_LANGUAGES)
    return blocks[-1] if blocks else open_block


def test_files(item_id: str, meta: dict) -> dict:
    """The test files and the fixed files of the folder, under tests/. ValueError when a test file is not the file
    of the checks of the data set (its sha256 in meta.json)."""
    files = {}
    for name in meta["tests"]:
        data = (DATA / item_id / name).read_bytes()
        if hashlib.sha256(data).hexdigest() != meta["checks"]["test_sha256"].get(name):
            raise ValueError(f"{item_id}/{name} is not the test file of the checks")
        files[f"tests/{name}"] = data.decode("utf-8")
    for name in meta["fixed_files"]:
        files[f"tests/{name}"] = (DATA / item_id / name).read_text(encoding="utf-8")
    return files


def expected_cases(tests: dict) -> list[int]:
    """The case numbers of the "ok N" lines of the test files: the cases of the tests."""
    return sorted({int(match.group(1)) for text in tests.values() for match in OK_SOURCE.finditer(text)})


def step(name: str, command: list, timeout: int, cwd: str = "candidate", scan: bool = False,
         memory_mb: int | None = None) -> dict:
    return {"group": "candidate", "name": name, "cmd": list(command), "timeout": timeout, "cwd": cwd, "needs": [],
            "scan": scan, "memory_mb": memory_mb}


def job_steps(meta: dict, language: str) -> list[dict]:
    """Copy the tests, write a new token in place of the placeholder, copy the candidate, build, then run."""
    steps = [step("copy-tests", ["cp", "-r", "tests", "candidate"], COPY_TIMEOUT, cwd="."),
             {**step("token", [], COPY_TIMEOUT), "token": OK_PLACEHOLDER},
             step("copy-candidate", ["cp", "candidate.txt", f"candidate/{meta['solution']}"], COPY_TIMEOUT, cwd=".")]
    steps += [step(f"build-{index}", command, BUILD_TIMEOUT) for index, command in enumerate(meta["build"])]
    return steps + [step("run", meta["run"], RUN_TIMEOUT, scan=True, memory_mb=MEMORY_MB.get(language))]


def docker_command(image: str, name: str) -> list[str]:
    return ["docker", "run", "--rm", "-i", "--name", name, "--network", "none", "--read-only",
            "--tmpfs", f"/tmp:rw,exec,size={TMPFS}", "--cap-drop", "ALL", "--security-opt", "no-new-privileges",
            "--user", "65534:65534", "--ulimit", "nofile=4096:4096", "--ulimit", "nproc=4096:4096",
            "-e", "HOME=/tmp", image, "python3", "-I", "/opt/hep/sandbox_main.py"]


def reply_steps(stdout: str, exit_code: int, token: str) -> list[dict]:
    """The steps of the reply. The container must print one line, a JSON object with the token of the job, and exit
    with 0. Else SandboxError."""
    lines = stdout.splitlines()
    if exit_code != 0 or len(lines) != 1:
        raise SandboxError(f"the sandbox exited with code {exit_code} and printed {len(lines)} lines")
    try:
        reply = json.loads(lines[0])
    except ValueError:
        raise SandboxError("the reply of the sandbox is not JSON") from None
    if not isinstance(reply, dict) or reply.get("reply_token") != token:
        raise SandboxError("the reply of the sandbox does not hold the token of the job")
    return reply["steps"]


def run_job(job: dict, image: str) -> list[dict]:
    """Run one job in a new container, with a new random token, and return the results of its steps."""
    token, name = secrets.token_hex(16), f"hep-{uuid.uuid4().hex[:10]}"
    timeout = sum(s["timeout"] for s in job["steps"]) + HOST_MARGIN
    try:
        done = subprocess.run(docker_command(image, name), input=json.dumps({**job, "reply_token": token}) + "\n",
                              capture_output=True, text=True, timeout=timeout)
    except subprocess.TimeoutExpired:
        subprocess.run(["docker", "rm", "-f", name], capture_output=True)
        raise SandboxError(f"the sandbox gave no reply in {timeout} s") from None
    if done.returncode != 0 and done.stderr:
        print(f"{name}: {done.stderr[-2000:]}", file=sys.stderr)
    return reply_steps(done.stdout, done.returncode, token)


def output_of(result: dict) -> str:
    text = result.get("output_head", "") + ("\n[...]\n" + result["output_tail"] if result.get("output_tail") else "")
    return text if len(text) <= OUTPUT_CHARS else text[:OUTPUT_CHARS // 2] + "\n[...]\n" + text[-OUTPUT_CHARS // 2:]


def ok_summary(printed: set, expected: set) -> dict:
    missing, extra = sorted(expected - printed), sorted(printed - expected)
    return {"printed": len(printed), "missing": missing[:SHOWN], "missing_count": len(missing),
            "extra": extra[:SHOWN], "extra_count": len(extra)}


def judge(steps: list, expected: list) -> dict:
    """The pass rule: the run exits with 0 in its time limit, prints no failure line, and prints "ok N" with the
    token of the job for each expected N and for no other N. A failed item names its failed step."""
    run = next((s for s in steps if s["name"] == "run"), {})
    failed = next((s for s in steps if not s.get("passed") and not s.get("skipped")), None)
    ok, exit_zero = ok_summary(set(run.get("ok_cases") or []), set(expected)), bool(run.get("passed"))
    passed = exit_zero and not run.get("failed_cases") and not ok["missing_count"] and not ok["extra_count"]
    result = {"passed": passed, "built": bool(run) and not run.get("skipped"), "exit_zero": exit_zero,
              "timed_out": bool(failed and failed.get("timed_out")),
              "memory_limit": bool(failed and failed.get("memory_limit")),
              "first_failed_case": min(run["failed_cases"]) if run.get("failed_cases") else None, "ok": ok}
    failed_step = failed or (None if passed else run)
    if failed_step:
        result.update(failed_step=failed_step["name"], output=output_of(failed_step))
    return result


def score_item(item_id: str, code: str | None, image: str) -> dict:
    if code is None:
        return {"id": item_id, "passed": False, "failed_step": "extract"}
    meta = read_meta(item_id)
    tests = test_files(item_id, meta)
    job = {"files": {**tests, "candidate.txt": code}, "steps": job_steps(meta, item_id.split("/")[0]),
           "case_pattern": CASE_PATTERN}
    return {"id": item_id, **judge(run_job(job, image), expected_cases(tests))}


def safe_score(item_id: str, code: str | None, image: str) -> dict:
    try:
        return score_item(item_id, code, image)
    except (SandboxError, ValueError, OSError) as error:
        return {"id": item_id, "error": str(error)}


def read_samples(path: Path) -> dict:
    """The code of each id of a JSON lines file: its "code", or the code of its "reply" (extract_code)."""
    samples = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        if line.strip():
            record = json.loads(line)
            code = record["code"] if "code" in record else extract_code(record["reply"], record["id"].split("/")[0])
            samples[record["id"]] = code
    return samples


def stored_code(ids: list[str], field: str) -> dict:
    """The solution ("solution") or the first solution ("first_solution") of the data set for each id."""
    return {item_id: (DATA / item_id / read_meta(item_id)[field]).read_text(encoding="utf-8") for item_id in ids}


def read_results(out: Path) -> dict:
    """The last result of each id of the out file."""
    if not out.exists():
        return {}
    records = [json.loads(line) for line in out.read_text(encoding="utf-8").splitlines() if line.strip()]
    return {record["id"]: record for record in records}


def score(candidates: dict, image: str, workers: int, out: Path) -> dict:
    """Score each candidate and add its result to the out file. An id of the out file with a result is skipped:
    thus a new run continues a stopped run. Returns the last result of each candidate."""
    done = {item_id for item_id, record in read_results(out).items() if "error" not in record}
    todo = {item_id: code for item_id, code in candidates.items() if item_id not in done}
    with ThreadPoolExecutor(workers) as pool, out.open("a", encoding="utf-8") as sink:
        futures = [pool.submit(safe_score, item_id, code, image) for item_id, code in todo.items()]
        for future in as_completed(futures):
            sink.write(json.dumps(future.result()) + "\n")
            sink.flush()
    return {item_id: record for item_id, record in read_results(out).items() if item_id in candidates}


def summary(results: dict) -> str:
    """The passed items of each language and of all languages, and the items with no result."""
    lines = []
    for language in LANGUAGES:
        mine = [record for item_id, record in results.items() if item_id.split("/")[0] == language]
        if mine:
            lines.append(f"{language:<11} {sum(bool(r.get('passed')) for r in mine):>5} of {len(mine)}")
    errors = sum("error" in record for record in results.values())
    lines.append(f"{'all':<11} {sum(bool(r.get('passed')) for r in results.values()):>5} of {len(results)}"
                 f" ({errors} with no result)")
    return "\n".join(lines)


def parse_numbers(text: str | None) -> set | None:
    return None if text is None else {int(part) for part in text.split(",")}


def parse_args(argv: list[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("command", choices=["prompts", "score"])
    parser.add_argument("samples", nargs="?", type=Path, help="JSON lines with an id and a code or a reply")
    parser.add_argument("--reference", action="store_true", help="score the solutions of the data set")
    parser.add_argument("--first-solutions", action="store_true", help="score the first solutions of Claude Opus 5.6")
    parser.add_argument("--languages", help="a comma list of languages (default: all)")
    parser.add_argument("--problems", help="a comma list of problem numbers (default: all)")
    parser.add_argument("--image", default=IMAGE, help=f"the tag of the sandbox image (default {IMAGE})")
    parser.add_argument("--workers", type=int, default=4, help="the containers at the same time (default 4)")
    parser.add_argument("--out", type=Path, default=Path("results.jsonl"), help="the results (default results.jsonl)")
    return parser.parse_args(argv)


def candidates_of(args: argparse.Namespace, ids: list[str]) -> dict:
    if args.reference or args.first_solutions:
        return stored_code(ids, "solution" if args.reference else "first_solution")
    if args.samples is None:
        raise SystemExit("give a samples file, --reference or --first-solutions")
    samples = read_samples(args.samples)
    return {item_id: samples[item_id] for item_id in ids if item_id in samples}


def main(argv: list[str]) -> int:
    args = parse_args(argv)
    languages = None if args.languages is None else set(args.languages.split(","))
    if languages and not languages <= set(LANGUAGES):
        raise SystemExit(f"unknown languages: {', '.join(sorted(languages - set(LANGUAGES)))}")
    ids = item_ids(languages, parse_numbers(args.problems))
    if args.command == "prompts":
        for item_id in ids:
            print(json.dumps({"id": item_id, "prompt": build_prompt(item_id)}))
        return 0
    results = score(candidates_of(args, ids), args.image, args.workers, args.out)
    print(summary(results))
    return 1 if any("error" in record for record in results.values()) else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
