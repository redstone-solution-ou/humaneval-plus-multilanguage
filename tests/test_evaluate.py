import json
import shutil

import pytest

import evaluate

FENCE = "`" * 3


def run_step(**fields):
    return {"name": "run", "group": "candidate", "passed": True, "failed_cases": [], "ok_cases": [0, 1, 2],
            "output_head": "ok 0\nok 1\nok 2\n", **fields}


def test_judge_passes_when_each_case_prints_ok():
    result = evaluate.judge([run_step()], [0, 1, 2])
    assert result["passed"] and "failed_step" not in result


@pytest.mark.parametrize("fields", [{"ok_cases": [0, 1]}, {"ok_cases": [0, 1, 2, 3]}, {"failed_cases": [2]},
                                    {"passed": False, "exit_code": 1}])
def test_judge_fails_the_run(fields):
    result = evaluate.judge([run_step(**fields)], [0, 1, 2])
    assert not result["passed"] and result["failed_step"] == "run"


def test_judge_names_a_failed_build():
    steps = [{"name": "build-0", "group": "candidate", "passed": False, "output_head": "error"},
             {"name": "run", "group": "candidate", "skipped": True, "passed": False}]
    result = evaluate.judge(steps, [0])
    assert (result["passed"], result["built"], result["failed_step"]) == (False, False, "build-0")


def test_judge_keeps_the_time_limit_and_the_memory_limit():
    result = evaluate.judge([run_step(passed=False, timed_out=True, memory_limit=True)], [0, 1, 2])
    assert result["timed_out"] and result["memory_limit"]


def test_extract_code_takes_the_last_block_after_the_thinking():
    reply = f"{FENCE}python\nold\n{FENCE}\n</think>\n{FENCE}python\nfirst\n{FENCE}\ntext\n{FENCE}python\nlast\n{FENCE}\n"
    assert evaluate.extract_code(reply, "python") == "last\n"
    assert evaluate.extract_code(f"{FENCE}python\nold\n{FENCE}\n</think>\nno code", "python") is None


def test_extract_code_takes_an_open_block_at_the_end():
    assert evaluate.extract_code(f"text\n{FENCE}rust\nfn f() {{}}\n", "rust") == "fn f() {}\n"
    assert evaluate.extract_code("no code", "rust") is None


def test_extract_code_keeps_a_fence_in_a_julia_doc_string():
    code = f'"""\n{FENCE}julia\nf(1)\n{FENCE}\n"""\nf(x) = x\n'
    assert evaluate.extract_code(f"{FENCE}julia\n{code}{FENCE}\n", "julia") == code
    assert evaluate.extract_code(f"{FENCE}rust\n{code}{FENCE}\n", "rust") == f'"""\n{FENCE}julia\nf(1)\n'


def test_reply_steps_needs_one_line_with_the_token():
    reply = json.dumps({"reply_token": "abc", "steps": [run_step()]})
    assert evaluate.reply_steps(reply + "\n", 0, "abc")[0]["name"] == "run"
    for stdout, code, token in [(reply, 0, "xyz"), (reply + "\n" + reply, 0, "abc"), (reply, 1, "abc"),
                                ("not json", 0, "abc")]:
        with pytest.raises(evaluate.SandboxError):
            evaluate.reply_steps(stdout, code, token)


def test_job_steps_copy_the_tests_and_the_candidate_then_build_and_run():
    meta = evaluate.read_meta("rust/HumanEval_0")
    steps = evaluate.job_steps(meta, "rust")
    assert [s["name"] for s in steps] == ["copy-tests", "token", "copy-candidate", "build-0", "run"]
    assert steps[2]["cmd"] == ["cp", "candidate.txt", "candidate/solution.rs"]
    assert steps[-1]["scan"] and steps[-1]["memory_mb"] == 4096
    assert evaluate.job_steps(evaluate.read_meta("java/HumanEval_0"), "java")[-1]["memory_mb"] is None


def test_item_ids_hold_each_problem_in_each_language():
    ids = evaluate.item_ids()
    assert len(ids) == 164 * 27 == len(set(ids))
    assert ids[:2] == ["python/HumanEval_0", "javascript/HumanEval_0"]
    assert evaluate.item_ids({"go"}, {7}) == ["go/HumanEval_7"]


def test_prompt_holds_the_instruction_and_the_question():
    prompt = evaluate.build_prompt("octave/HumanEval_0")
    question = (evaluate.DATA / "octave/HumanEval_0/question.m").read_text(encoding="utf-8")
    assert prompt.startswith("Complete the MATLAB/Octave code below.")
    assert f"{FENCE}matlab\n{question.rstrip()}\n{FENCE}\n" in prompt


def test_test_files_hold_the_tests_and_the_fixed_files():
    files = evaluate.test_files("go/HumanEval_0", evaluate.read_meta("go/HumanEval_0"))
    assert set(files) == {"tests/solution_test.go", "tests/go.mod"}
    assert evaluate.expected_cases(files)[:3] == [0, 1, 2]


def test_test_files_refuse_a_changed_test_file(tmp_path, monkeypatch):
    shutil.copytree(evaluate.DATA / "c/HumanEval_0", tmp_path / "c/HumanEval_0")
    (tmp_path / "c/HumanEval_0/test.c").write_text("int main(void) { return 0; }\n", encoding="utf-8")
    monkeypatch.setattr(evaluate, "DATA", tmp_path)
    with pytest.raises(ValueError, match="not the test file of the checks"):
        evaluate.test_files("c/HumanEval_0", evaluate.read_meta("c/HumanEval_0"))


def test_score_skips_the_ids_with_a_result(tmp_path, monkeypatch):
    out = tmp_path / "results.jsonl"
    out.write_text(json.dumps({"id": "a", "passed": True}) + "\n" + json.dumps({"id": "b", "error": "x"}) + "\n")
    calls = []
    monkeypatch.setattr(evaluate, "safe_score", lambda item_id, code, image: calls.append(item_id) or
                        {"id": item_id, "passed": False})
    results = evaluate.score({"a": "code", "b": "code"}, "image", 1, out)
    assert calls == ["b"] and results == {"a": {"id": "a", "passed": True}, "b": {"id": "b", "passed": False}}
    assert evaluate.summary(results).splitlines()[-1].split() == ["all", "1", "of", "2", "(0", "with", "no", "result)"]


def test_score_item_without_code_fails_with_no_sandbox():
    assert evaluate.score_item("rust/HumanEval_0", None, "no-image") == {"id": "rust/HumanEval_0", "passed": False,
                                                                       "failed_step": "extract"}
