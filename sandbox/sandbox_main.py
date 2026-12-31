"""The program of the humaneval_plus sandbox: it runs the steps of one job.

The host sends one JSON object on stdin: the files of the job, its steps, a
pattern of the failure lines, the paths to send back and a random token. A
step runs one command in a folder of the job, with a time limit, and its
output and errors go to one log. The steps of a group stop at the first step
that fails. A group with "needs" runs only after each named group passed. The
program then sends one JSON object on stdout: the result of each step, the
files and the token. The host accepts only this line, with this token.

The program is not dumpable (hide_from_steps). Thus no process of a step can
open its stdin or its stdout in /proc/1/fd: a step cannot write a line to the
host, or read the reply and its token.

A token step writes a new random token in place of the placeholder of each
"ok N" line of the files of its folder. The case numbers of the failure lines
come from the whole log of a step. The case numbers of the "ok N" lines also
come from it, when the group of the step has a token: only the lines with this
token count. The result keeps only the head and the tail of the log, and the
text after the first failure line. Each step runs in a new process group,
which the program kills at the end of the step. A process that starts a new
session leaves this group, and it can stay to the end of the job.

A step also stops at the memory limit. Each MEMORY_POLL_SECONDS and at the
exit of the step, the program adds the resident memory of all the live
processes under it (job_memory): the processes of the step, and the processes
of earlier steps that left their group. File pages do not count, and a peak
shorter than MEMORY_POLL_SECONDS can pass unseen. Above MAX_MEMORY_BYTES, the
program kills all these processes until 2 scans in a row find none (end_job),
and the step fails with "memory_limit". When a process of the job still lives
after STOP_SECONDS, the job ends with no reply: the next step must not start.
Rootless Docker without cgroups ignores --memory, and some runtimes (Node.js,
the JVM, .NET, GHC, Go) reserve an address space that is much larger than their
memory. Thus a limit of the address space (memory_mb) cannot cover each
language. The program is a child subreaper (adopt_orphans): a process whose
parent ends stays under the program. A process lives while one of its threads
lives, also when its first thread (the leader) is a zombie. In the container,
the program is the first process of its PID namespace, thus each process of
/proc is a process of the job. Also, a kill goes through a PID file descriptor,
and only to the process of the scan: the same PID and the same start time, in
clock ticks (kill_member). Thus a PID that names another process after the
scan gets no signal.
"""
import ctypes
import json
import os
import re
import resource
import secrets
import signal
import subprocess
import sys
import tempfile
import time
from pathlib import Path

ROOT = Path("/tmp/job")
HEAD_CHARS = 6000
TAIL_CHARS = 6000
FAILURE_CHARS = 3000
SCAN_BLOCK = 1 << 20
MAX_FILE_BYTES = 1 << 30
MAX_COLLECT_BYTES = 256 << 20
MAX_OK_CASES = 100_000
MAX_LINE_BYTES = 1 << 20
TOKEN_BYTES = 16
REPLY_TOKEN = "reply_token"
PR_SET_DUMPABLE = 4
PR_SET_CHILD_SUBREAPER = 36
MAX_MEMORY_BYTES = 8 << 30
MEMORY_POLL_SECONDS = 0.1
MEMORY_FIELDS = (b"RssAnon:", b"RssShmem:")
ENDED_STATES = (b"Z", b"X")
STOP_SECONDS = 10
STOP_PAUSE_SECONDS = 0.02
MEMORY_NOTE = "\n[sandbox] the processes of the job used more than {mib} MiB of memory: the sandbox stopped them\n"


def safe_path(root: Path, relative: str) -> Path:
    path = (root / relative).resolve()
    if path != root and root not in path.parents:
        raise ValueError(f"the path {relative} is outside the job folder")
    return path


def write_files(root: Path, files: dict) -> None:
    for relative, text in files.items():
        path = safe_path(root, relative)
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, encoding="utf-8")


def limit_resources(memory_mb):
    def apply() -> None:
        resource.setrlimit(resource.RLIMIT_CORE, (0, 0))
        resource.setrlimit(resource.RLIMIT_FSIZE, (MAX_FILE_BYTES, MAX_FILE_BYTES))
        if memory_mb:
            size = memory_mb << 20
            resource.setrlimit(resource.RLIMIT_AS, (size, size))
    return apply


def stop_group(process: subprocess.Popen) -> None:
    """Kill the process group of a step, then wait for the end of its first process, STOP_SECONDS at most. RuntimeError
    after this time: then the next step must not start, and the job ends with no reply."""
    try:
        os.killpg(process.pid, signal.SIGKILL)
    except ProcessLookupError:
        pass
    try:
        process.wait(timeout=STOP_SECONDS)
    except subprocess.TimeoutExpired:
        raise RuntimeError("the first process of a step still lives after its kill") from None


def process_state(pid: int) -> tuple[bytes, int, int] | None:
    """The state, the parent and the start time of a process (its stat in /proc), or None after its end."""
    try:
        stat = Path(f"/proc/{pid}/stat").read_bytes()
    except OSError:
        return None
    fields = stat[stat.rindex(b")") + 2:].split()
    return fields[0], int(fields[1]), int(fields[19])


def thread_ids(pid: int) -> list[str]:
    try:
        return os.listdir(f"/proc/{pid}/task")
    except OSError:
        return []


def lives(pid: int, state: bytes) -> bool:
    """True while a thread of the process lives: a zombie leader (ENDED_STATES) can have live threads."""
    return state not in ENDED_STATES or len(thread_ids(pid)) > 1


def scan() -> dict[int, tuple[int, int]]:
    """The parent and the start time of each live process of /proc (lives). A process that ends during the read is not
    in the result."""
    found = {}
    for name in filter(str.isdigit, os.listdir("/proc")):
        state = process_state(int(name))
        if state and lives(int(name), state[0]):
            found[int(name)] = state[1:]
    return found


def descendants(pid: int) -> dict[int, int]:
    """The start time of each live process under a process: its children, their children, and so on."""
    table, children = scan(), {}
    for child, (parent, _) in table.items():
        children.setdefault(parent, set()).add(child)
    found, todo = set(), [pid]
    while todo:
        below = children.get(todo.pop(), set()) - found - {pid}
        found |= below
        todo += below
    return {child: table[child][1] for child in found}


def memory_fields(path: str) -> list[int]:
    try:
        lines = Path(path).read_bytes().splitlines()
    except OSError:
        return []
    return [int(line.split()[1]) << 10 for line in lines if line.startswith(MEMORY_FIELDS)]


def resident_bytes(pid: int) -> int:
    """The resident memory of a process without its file pages (RssAnon and RssShmem of its status), 0 after its
    end. A zombie leader gives no memory: then the first thread of the process that gives it counts."""
    for path in [f"/proc/{pid}/status"] + [f"/proc/{pid}/task/{thread}/status" for thread in thread_ids(pid)]:
        found = memory_fields(path)
        if found:
            return sum(found)
    return 0


def job_memory() -> int:
    """The resident memory of the processes under the program (resident_bytes)."""
    return sum(resident_bytes(pid) for pid in descendants(os.getpid()))


def exit_code_within(process: subprocess.Popen, seconds: float) -> int | None:
    try:
        return process.wait(timeout=max(0.0, seconds))
    except subprocess.TimeoutExpired:
        return None


def wait_step(process: subprocess.Popen, timeout: float) -> tuple[int | None, bool, bool]:
    """The exit code of a step, and its stop at the time limit or at the memory limit (job_memory above
    MAX_MEMORY_BYTES, each MEMORY_POLL_SECONDS and at the exit of the step)."""
    deadline = time.monotonic() + timeout
    while True:
        code = exit_code_within(process, min(MEMORY_POLL_SECONDS, deadline - time.monotonic()))
        if job_memory() > MAX_MEMORY_BYTES:
            return None, False, True
        if code is not None:
            return code, False, False
        if time.monotonic() >= deadline:
            return None, True, False


def kill_member(pid: int, start: int) -> None:
    """Kill the process of a scan through a PID file descriptor, only when the process of this PID still has the start
    time of the scan. Thus a PID that names another process after the scan gets no signal."""
    try:
        handle = os.pidfd_open(pid)
    except OSError:
        return
    try:
        found = process_state(pid)
        if found and found[2] == start:
            signal.pidfd_send_signal(handle, signal.SIGKILL)
    except OSError:
        pass
    finally:
        os.close(handle)


def end_job() -> bool:
    """Kill the live processes of the job (kill_member) until 2 scans in a row find none, for STOP_SECONDS at most: a
    process can start a child before its kill, and a scan misses a process whose parent ends during the scan. True
    when no process of the job lives."""
    empty, deadline = 0, time.monotonic() + STOP_SECONDS
    while time.monotonic() < deadline:
        job = descendants(os.getpid())
        empty = 0 if job else empty + 1
        if empty == 2:
            return True
        for pid, start in job.items():
            kill_member(pid, start)
        time.sleep(STOP_PAUSE_SECONDS)
    return False


def stop_job(log) -> None:
    """At the memory limit: end the job (end_job), and end the log of the step with MEMORY_NOTE. RuntimeError when a
    process of the job still lives: then the next step must not start, and the job ends with no reply."""
    if not end_job():
        raise RuntimeError("a process of the job still lives after its stop at the memory limit")
    log.seek(0, os.SEEK_END)
    log.write(MEMORY_NOTE.format(mib=MAX_MEMORY_BYTES >> 20).encode())


def read_log(log) -> tuple[str, str, int]:
    """The head and the tail of the log, and its size in bytes."""
    size = log.seek(0, os.SEEK_END)
    log.seek(0)
    head = log.read(HEAD_CHARS * 4).decode("utf-8", "replace")[:HEAD_CHARS]
    log.seek(max(0, size - TAIL_CHARS * 4))
    tail = log.read().decode("utf-8", "replace")[-TAIL_CHARS:]
    return head, tail if size > HEAD_CHARS else "", size


def scan_failures(log, pattern: re.Pattern) -> tuple[list[int], str]:
    """The case numbers of the failure lines, and the text after the line of the smallest case."""
    found, best, text_of_best, carry = set(), None, "", ""
    log.seek(0)
    while True:
        block = log.read(SCAN_BLOCK)
        text = carry + block.decode("utf-8", "replace")
        for match in pattern.finditer(text):
            number = int(match.group(1))
            found.add(number)
            if best is None or number < best:
                best = number
                start = text.rfind("\n", 0, match.start()) + 1
                text_of_best = text[start:start + FAILURE_CHARS]
        if not block:
            break
        carry = text[-FAILURE_CHARS:]
    return sorted(found), text_of_best


def scan_ok(log, pattern: re.Pattern) -> list[int]:
    """The case numbers of the "ok N" lines, MAX_OK_CASES numbers at most. A block ends at its last line break, and
    the rest of the block goes to the next block: thus each line is read once. A line keeps its last MAX_LINE_BYTES
    bytes only."""
    found, carry = set(), b""
    log.seek(0)
    while len(found) < MAX_OK_CASES:
        block = log.read(SCAN_BLOCK)
        data = carry + block
        cut = data.rfind(b"\n") + 1 if block else len(data)
        found.update(int(m.group(1)) for m in pattern.finditer(data[:cut].decode("utf-8", "replace")))
        carry = data[cut:][-MAX_LINE_BYTES:]
        if not block:
            break
    return sorted(found)[:MAX_OK_CASES]


def write_token(folder: Path, placeholder: str) -> tuple[str, int]:
    """Write a new random token in place of the placeholder of each "ok N" line of the files of the folder. Return the
    token and the number of the lines."""
    token, count = secrets.token_hex(TOKEN_BYTES), 0
    source = re.compile(rb"\bok (\d{1,9}) " + re.escape(placeholder.encode()) + rb"\b")
    for path in sorted(p for p in folder.rglob("*") if p.is_file()):
        text, found = source.subn(rb"ok \1 " + token.encode(), path.read_bytes())
        if found:
            path.write_bytes(text)
            count += found
    return token, count


def token_pattern(token: str) -> re.Pattern:
    """The "ok N" lines with the token: the line ends after the token."""
    return re.compile(r"(?m)\bok (\d{1,9}) " + re.escape(token) + r"\r?$")


def token_step(step: dict, root: Path, tokens: dict) -> dict:
    """Write a new token into the folder of the step, and keep it for the scan of the run of its group."""
    started = time.monotonic()
    token, lines = write_token(safe_path(root, step.get("cwd", ".")), step["token"])
    tokens[step["group"]] = token
    return {"name": step["name"], "group": step["group"], "passed": True, "token": token, "lines": lines,
            "seconds": round(time.monotonic() - started, 3)}


def run_step(step: dict, root: Path, pattern: re.Pattern | None, ok_pattern: re.Pattern | None = None) -> dict:
    env = {**os.environ, **step.get("env", {})}
    with tempfile.TemporaryFile(dir="/tmp") as log:
        started = time.monotonic()
        process = subprocess.Popen(step["cmd"], cwd=safe_path(root, step.get("cwd", ".")), env=env,
                                   stdin=subprocess.DEVNULL, stdout=log, stderr=subprocess.STDOUT,
                                   start_new_session=True, preexec_fn=limit_resources(step.get("memory_mb")))
        code, timed_out, memory_limit = wait_step(process, step["timeout"])
        if memory_limit:
            stop_job(log)
        stop_group(process)
        seconds = round(time.monotonic() - started, 3)
        head, tail, size = read_log(log)
        cases, failure = scan_failures(log, pattern) if pattern else ([], "")
        ok = {"ok_cases": scan_ok(log, ok_pattern)} if ok_pattern else {}
    return {"name": step["name"], "group": step["group"], "exit_code": code, "timed_out": timed_out,
            "memory_limit": memory_limit, "seconds": seconds, "passed": code == 0 and not timed_out,
            "output_head": head, "output_tail": tail, "output_bytes": size, "failed_cases": cases[:50],
            "failure_text": failure, **ok}


def run_steps(steps: list, root: Path, pattern: re.Pattern | None) -> list[dict]:
    """Run the steps in their order. The "ok N" scan of a step uses the token of its group."""
    results, failed, passed, tokens = [], set(), {}, {}
    for step in steps:
        group = step["group"]
        blocked = group in failed or any(not passed.get(name, False) for name in step.get("needs", []))
        if blocked:
            failed.add(group)
            results.append({"name": step["name"], "group": group, "skipped": True, "passed": False})
            continue
        if "token" in step:
            result = token_step(step, root, tokens)
        else:
            scan, token = step.get("scan"), tokens.get(group)
            result = run_step(step, root, pattern if scan else None, token_pattern(token) if scan and token else None)
        results.append(result)
        if not result["passed"]:
            failed.add(group)
        passed[group] = group not in failed
    return results


def collect(root: Path, paths: list) -> dict:
    files, total = {}, 0
    for relative in paths:
        base = safe_path(root, relative)
        candidates = sorted(p for p in base.rglob("*") if p.is_file()) if base.is_dir() else [base]
        for path in candidates:
            if not path.is_file():
                continue
            total += path.stat().st_size
            if total > MAX_COLLECT_BYTES:
                raise ValueError("the files to send back are larger than the limit")
            files[str(path.relative_to(root))] = path.read_text(encoding="utf-8", errors="replace")
    return files


def prctl(option: int, value: int, name: str) -> None:
    libc = ctypes.CDLL(None, use_errno=True)
    if libc.prctl(option, value, 0, 0, 0) != 0:
        raise OSError(ctypes.get_errno(), f"prctl({name}) failed")


def hide_from_steps() -> None:
    """Make the program not dumpable. Then a process with no capability, as each process of a step, cannot open the
    files of the program in /proc (for example /proc/1/fd/1), and cannot read its memory."""
    prctl(PR_SET_DUMPABLE, 0, "PR_SET_DUMPABLE")


def adopt_orphans() -> None:
    """Make the program a child subreaper: a process of a step whose parent ends gets the program as its parent. Thus
    its memory counts (job_memory), and stop_job kills it."""
    prctl(PR_SET_CHILD_SUBREAPER, 1, "PR_SET_CHILD_SUBREAPER")


def main() -> None:
    hide_from_steps()
    adopt_orphans()
    job = json.loads(sys.stdin.readline())
    token = job[REPLY_TOKEN]
    ROOT.mkdir(parents=True, exist_ok=True)
    write_files(ROOT, job.get("files", {}))
    pattern = re.compile(job["case_pattern"]) if job.get("case_pattern") else None
    steps = run_steps(job["steps"], ROOT, pattern)
    reply = {"type": "result", REPLY_TOKEN: token, "steps": steps, "files": collect(ROOT, job.get("collect", []))}
    sys.stdout.write(json.dumps(reply) + "\n")
    sys.stdout.flush()


if __name__ == "__main__":
    main()
