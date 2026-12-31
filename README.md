# HumanEval+ in 27 languages

This repository holds the 164 problems of [HumanEval+](https://github.com/evalplus/evalplus) in 27 programming
languages: 4,428 problem folders. Each folder holds a question, the tests and a solution that passes the tests. The
tests of the 27 languages hold 3,304,281 cases. Some cases of HumanEval+ disagree with their docstring, and these
cases have a fix (see [Fixes of HumanEval+](#fixes-of-humaneval)).

![The pass rate of 3 models in each language](results/scores_by_language.png)

| Model | Passed items (of 4,428) | Pass rate | 95 % interval |
|---|---|---|---|
| Claude Opus 5.6, effort low | 4,354 | 98.33 % | 96.41 % to 99.82 % |
| Qwen 3.5 9B, thinking on | 2,930 | 66.17 % | 62.60 % to 69.56 % |
| Qwen 3.5 0.8B, thinking off | 346 | 7.81 % | 5.74 % to 10.12 % |

The 2 Qwen models got the prompt of `evaluate.py`: the question file and one fixed instruction. Claude got a
different prompt. Its solutions are the first solutions of the translation sessions. For each language other than
Python, the prompt of these sessions also gave up to 5 test cases with their expected values (see [Method](#method)).
Thus the score of Claude is not a benchmark score. `python evaluate.py score --first-solutions` runs the stored first
solutions of Claude again. It gives the stored result of each of the 4,428 items: 4,354 passed items.
[results/scores.json](results/scores.json) gives the score in each language and the sampling settings. The interval
of a language is a Wilson score interval. The interval of all the languages comes from a bootstrap over the problems.

## Languages

| Language | Toolchain | Kept cases |
|---|---|---|
| Python | Python 3.14 | 123,859 |
| JavaScript | Node.js 22.22 (ES modules, node:test) | 122,685 |
| TypeScript | TypeScript 7.1 (tsc --strict), Node.js 22.22, node:test | 122,694 |
| Java | Java 25 (OpenJDK 25.0.5) | 122,698 |
| C# | C# 14 (.NET SDK 10.0.116) | 122,879 |
| C | C17 (GCC 15.2) | 121,361 |
| C++ | C++20 (GCC 15.2) | 121,174 |
| C++26 | C++26 (GCC 15.2, -std=c++26) | 121,495 |
| Rust | Rust 1.93 (edition 2024, std only) | 121,795 |
| Haskell | GHC 9.10.3 (boot packages) | 122,954 |
| OCaml | OCaml 5.4 (with the str and unix libraries) | 121,350 |
| F# | F# 10 (.NET SDK 10.0.116) | 122,845 |
| Clojure | Clojure 1.12 (clojure.test) | 123,079 |
| Scala | Scala 3.3.9 LTS | 122,953 |
| Go | Go 1.26 (go test) | 122,479 |
| Kotlin | Kotlin 2.5 (JVM, Java 25) | 122,526 |
| PHP | PHP 8.5 (with mbstring and bcmath) | 122,681 |
| Ruby | Ruby 3.3 (minitest 5.26) | 123,046 |
| Elixir | Elixir 1.18 (Erlang/OTP 27, ExUnit) | 123,062 |
| Julia | Julia 1.13 (Test) | 122,701 |
| R | R 4.5 (base packages) | 121,321 |
| MATLAB/Octave | GNU Octave 11.1 (MATLAB-compatible code) | 121,230 |
| Lua | Lua 5.4 | 122,227 |
| Perl | Perl 5.40 (Test::More) | 122,537 |
| Bash | Bash 5.3 (with coreutils, gawk and bc) | 122,129 |
| Swift | Swift 6.1 (with Foundation) | 121,476 |
| Erlang | Erlang/OTP 27 (EUnit) | 123,045 |

The tests of a language skip a case when the types of the language cannot hold a value of the case. For example, a
64-bit integer type cannot hold an integer above 2^63. Thus the number of kept cases changes with the language.

## Files

| Path | Content |
|---|---|
| `data/<language>/HumanEval_<n>/` | One problem in one language (see below) |
| `data/cases/HumanEval_<n>.json` | The cases of one problem as Python text: the inputs and the expected value of each case. For a problem with a fix, also the values of HumanEval+ (`correction`) |
| `data/cases/manifest.json` | The sha256 of each case file, of the source file of HumanEval+ and of the table of fixes |
| `data/levels.json` | The level of each problem, with one sentence of reason |
| `sandbox/` | The Docker image of the 27 toolchains, and the sandbox program that runs the tests in a container |
| `evaluate.py` | The prompts, and the tests of candidate code in the sandbox |
| `results/` | The scores of the 3 models |

A problem folder holds:

- `question.<ext>`: the question, with the signature, a doc comment and a stub body.
- The solution, with the file name that the tests use, for example `solution.rs`, `Solution.java`, or
  `<entry point>.m` for Octave.
- The test files, and the fixed files of the language, for example `go.mod`.
- `meta.json`: the file names, the build and run commands and the case counts. It also gives the result of the
  checks, the result of the first solution of Claude, and the fixes of the folder.
- `adapter/`: the parts that make the tests (`helper.<ext>`, `render.py`, `types.json` and `signature.txt`), and
  `first_solution.<ext>`, the first solution of the translation session.

## Run the tests

You need Docker and Python 3.10 or newer. `evaluate.py` uses only the standard library.

1. Build the sandbox image. The build downloads approximately 4 GB, and the image is approximately 8 GB.

   ```bash
   docker build -t humaneval-plus-multilanguage sandbox
   ```

2. Check the image with the solutions of one problem. The result must be 27 of 27.

   ```bash
   python evaluate.py score --reference --problems 0 --out reference.jsonl
   ```

3. Write the prompts: one JSON line for each item, with its id (`<language>/HumanEval_<n>`) and its prompt.

   ```bash
   python evaluate.py prompts > prompts.jsonl
   ```

4. Send each prompt to the model. Write one JSON line for each reply, for example
   `{"id": "rust/HumanEval_0", "reply": "..."}`. A line can give `"code"` in place of `"reply"`.

5. Run the tests.

   ```bash
   python evaluate.py score replies.jsonl --out results.jsonl --workers 8
   ```

The command prints the passed items of each language. `results.jsonl` gets one line for each item, with the failed
step and its output. A new run with the same `--out` file continues a stopped run. `--languages` and `--problems`
select items, for example `--languages rust,go --problems 0,1,2`. `--first-solutions` scores the stored first
solutions of Claude.

The code of a reply is the last closed code block after the last `</think>`. When the reply has no closed block, the
code is a block with no closing fence at the end of the reply.

### The pass rule

An item passes when:

- the tests build with the code.
- the run exits with 0 in its time limit.
- the run prints no failure line (`case N:`).
- the run prints `ok N` for each case of the tests, and for no other N.

The tests print the `ok N` line of a case only when the case passes. The test files hold a placeholder in place of
a token. For each run, the sandbox program writes a new random token in place of the placeholder, before the code
comes into the folder. The scan counts only the `ok N` lines with this token. Thus code that calls `exit(0)`, or that
prints the lines itself, fails.

The comparison is the comparison of HumanEval+. It is exact, but a float compares with
|result - expected| <= 1e-6 + 1e-7 × |expected|. HumanEval/32 (`find_zero`) has its own check (see
[Fixes of HumanEval+](#fixes-of-humaneval)).

Each item runs in a new container, with no network, a read-only file system and a `/tmp` of 4 GB. The build has a
time limit of 600 s, and the run has a time limit of 300 s. Above 8 GiB of memory, the sandbox program stops the
processes of the item. In 11 languages, the run also has a limit of 4 GiB of address space.

## Method

**Source.** HumanEval+ v0.1.10 of EvalPlus, at revision `d32357cf` of
[evalplus/humanevalplus](https://huggingface.co/datasets/evalplus/humanevalplus).

**Cases.** A parse of the test code of HumanEval+ gives the inputs and the expected value of each case. The parse
does not run the test code. The test code of 6 problems (14, 15, 83, 100, 130 and 139) calls a reference function.
For these problems, a run of the canonical solution gives the expected values. The data set skips each case with a
Python text of more than 100,000 characters, because no compiler takes such literals. This skips 67 of the 123,981
cases, all in these 6 problems.

**Translation.** One session of Claude Opus 5.6 at effort low translated one problem into one language. The session
had no tools, and its prompt never gave the canonical solution. The prompt gave:

- the Python prompt of the problem and its entry point.
- the shapes and the ranges of the values, and up to 5 cases with their expected values.
- the rules of the language.

The reply gave the signature, the question and the solution. It also gave the types of the values, a check helper,
and a renderer: a Python function that writes one case as code of the language. For Python, the question and the
tests are the ones of HumanEval+. The Python session got only the prompt, and it wrote only the solution.

**Tests.** The case values never go through a model. The renderer of the reply runs in the sandbox on each case, with
encoders of the literals of each language. The encoders write each string with all its escapes, and each float as a
literal that gives the same double. The minimum integer type is a 64-bit integer, a 63-bit integer in OCaml, and a
double in JavaScript, TypeScript, R and Octave. `meta.json` gives the number of skipped cases for each reason.

**Checks.** A folder is valid when all these checks pass:

- The tests build with the solution and pass on it.
- The tests build with the question and fail on it.
- A changed expected value of the last case fails the solution at this case only. Thus the helper compares the
  result with the expected value.
- The solution fails the skipped cases of numbers. Thus a type skips only the values that it cannot hold.
- The signature is in the question and in the solution.

All 4,428 folders are valid.

**Fixes of the translations.** Sessions of Claude Fable 5.2 at effort medium fixed the folders that failed a check.
Other sessions of this model removed from the questions each statement and each example that the Python prompt does
not give. Thus
the questions of all the languages give the same information. `meta.json` keeps each fix, with its parts and its
reason.

**Levels.** One session of Claude Opus 5.6 at effort low gave the level of each problem, on an absolute scale of 5
levels. 70 problems are very easy, 91 are easy and 3 are medium (32, 129 and 132). No problem is hard or very hard.

## Fixes of HumanEval+

Each case or docstring example of HumanEval+ that disagrees with its docstring has a fix. A fix of the examples
changes only the docstring of the prompt, and the tests do not change. The canonical solutions of the original
HumanEval give the new values of HumanEval/125 and /132.

| Problem | The rule of the docstring | The fix | Changed cases | Added cases | Removed cases |
|---|---|---|---|---|---|
| HumanEval/125 `split_words` | "a list of words split on ... commas" | No empty word, as in the original HumanEval | 2 | 0 | 0 |
| HumanEval/132 `is_nested` | "a valid subsequence of brackets where at least one bracket in the subsequence is nested" | A subsequence, as in the original HumanEval: `'[][][]'` gives True | 30 | 0 | 0 |
| HumanEval/141 `file_name_check` | "starts with a letter from the latin alphapet ('a'-'z' and 'A'-'Z')", "not more than three digits ('0'-'9')" | Only 'a'-'z' and 'A'-'Z' are a first letter, and only '0'-'9' are digits | 4 | 7 | 0 |
| HumanEval/99 `closest_integer` | "returns the closest integer to it", ties "away from zero" | The exact decimal value of the string: `'-578000000007654321.12345'` gives -578000000007654321. HumanEval+ uses the float of the string and gives -578000000007654272 | 15 | 0 | 0 |
| HumanEval/147 `get_max_triples` | "Return the number of triples" | n <= 2 gives the integer 0, and HumanEval+ gives False | 2 | 0 | 0 |
| HumanEval/47 `median` | The example `median([-10, 4, 6, 1000, 10, 20])` | The example gives 8.0, as case 1 of the tests. HumanEval+ gives 15.0 | 0 | 0 | 0 |
| HumanEval/116 `sort_array` | The 3 examples | The examples give the results of the rule of the docstring, as cases 0, 1 and 2 of the tests. The third example gets its `==` | 0 | 0 | 0 |
| HumanEval/32 `find_zero` | "find_zero find x such that poly(x) = 0", "only takes list xs having even number of coefficients and largest non zero coefficient" | A new check of the root (see below). The tests keep no case with a leading coefficient of 0 | 0 | 0 | 62 |

The 7 added cases of HumanEval/141 test the 2 rules with non-ASCII text. `'Éxample.txt'`, `'Ωmega.exe'` and
`'Ａpple.dll'` give 'No'. `'a١٢٣٤.txt'`, `'file१२३४.dll'`, `'b１２３４.exe'` and `'x123٤.txt'` give 'Yes'. On each of
them, the canonical solution of HumanEval+ gives the other value.

For `find_zero`, a result x passes when |poly(xs, x)| <= 1e-4. The width d is 1e-6 × max(1, |x|). The result x also
passes when poly(xs, x - d) and poly(xs, x + d) have opposite signs, or when one of them is 0. The check of HumanEval+ is
the first part only. At a root with large terms, the best double can fail it: at the root -567.54 of case 476,
|poly| is approximately 9e15. With the new check, the canonical solution of HumanEval+ passes all 886 cases of
HumanEval+. The 62 removed cases are all the cases with a leading coefficient of 0 (the coefficient of the highest
power). The docstring does not allow them, and such a case can fail a solution that obeys the docstring.

These problems keep the cases of HumanEval+:

- HumanEval/91 `is_bored`: the canonical solution counts a sentence only when it starts with "I" and a space. The
  docstring does not give this rule.
- HumanEval/22 and /151: the docstring does not say if a bool is an integer.

## Limits

- Code that reads the test files at run time can find the token of its run.
- A model that trains on this data set cannot get a valid score on it. This also applies to MultiPL-E, which has
  the same problems.
- The levels come from one model.

## License

The data set and the code of this repository are under the Apache License 2.0 ([LICENSE](LICENSE)). The data set is
a changed version of HumanEval (MIT License, OpenAI) and of HumanEval+ (Apache License 2.0, EvalPlus).
[licenses/](licenses) holds their license texts, and [NOTICE](NOTICE) gives the changes.

## Citation

HumanEval:

```bibtex
@article{chen2021codex,
  title={Evaluating Large Language Models Trained on Code},
  author={Mark Chen and Jerry Tworek and Heewoo Jun and Qiming Yuan and Henrique Ponde de Oliveira Pinto and Jared Kaplan and Harri Edwards and Yuri Burda and Nicholas Joseph and Greg Brockman and Alex Ray and Raul Puri and Gretchen Krueger and Michael Petrov and Heidy Khlaaf and Girish Sastry and Pamela Mishkin and Brooke Chan and Scott Gray and Nick Ryder and Mikhail Pavlov and Alethea Power and Lukasz Kaiser and Mohammad Bavarian and Clemens Winter and Philippe Tillet and Felipe Petroski Such and Dave Cummings and Matthias Plappert and Fotios Chantzis and Elizabeth Barnes and Ariel Herbert-Voss and William Hebgen Guss and Alex Nichol and Alex Paino and Nikolas Tezak and Jie Tang and Igor Babuschkin and Suchir Balaji and Shantanu Jain and William Saunders and Christopher Hesse and Andrew N. Carr and Jan Leike and Josh Achiam and Vedant Misra and Evan Morikawa and Alec Radford and Matthew Knight and Miles Brundage and Mira Murati and Katie Mayer and Peter Welinder and Bob McGrew and Dario Amodei and Sam McCandlish and Ilya Sutskever and Wojciech Zaremba},
  year={2021},
  eprint={2107.03374},
  archivePrefix={arXiv},
  primaryClass={cs.LG}
}
```

HumanEval+:

```bibtex
@inproceedings{evalplus,
  title = {Is Your Code Generated by Chat{GPT} Really Correct? Rigorous Evaluation of Large Language Models for Code Generation},
  author = {Liu, Jiawei and Xia, Chunqiu Steven and Wang, Yuyao and Zhang, Lingming},
  booktitle = {Thirty-seventh Conference on Neural Information Processing Systems},
  year = {2023},
  url = {https://openreview.net/forum?id=1qvx610Cu7},
}
```
