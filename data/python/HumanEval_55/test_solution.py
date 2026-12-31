import math
import sys
import unittest

from solution import fib

if hasattr(sys, "set_int_max_str_digits"):
    sys.set_int_max_str_digits(0)
CANDIDATE = fib
ATOL = 0


def is_floats(x) -> bool:
    if isinstance(x, float):
        return True
    if isinstance(x, (list, tuple)):
        return all(isinstance(i, float) for i in x)
    return False


def same_shape(out, exp) -> bool:
    """True when out has the shape of exp: a float for a float, a list or a tuple of floats of the same length."""
    if isinstance(exp, float):
        return isinstance(out, float)
    if isinstance(exp, (list, tuple)):
        return type(out) is type(exp) and len(out) == len(exp) and all(isinstance(i, float) for i in out)
    return False


def allclose(out, exp, rtol: float, atol: float) -> bool:
    """np.allclose(out, exp, rtol, atol) for a float, or a flat list or tuple of floats, of the same shape."""
    pairs = zip(out, exp) if isinstance(exp, (list, tuple)) else [(out, exp)]
    return all(isinstance(b, (int, float)) and abs(a - b) <= atol + rtol * abs(b) for a, b in pairs)


def check(case: int, args: list, expected) -> None:
    """The assertion of HumanEval+: exact, or np.allclose for the floats when the result has their shape."""
    atol = ATOL
    out = CANDIDATE(*args)
    exact_match = out == expected
    if atol == 0 and is_floats(expected):
        atol = 1e-6
    if not exact_match and atol != 0 and same_shape(out, expected):
        passed = allclose(out, expected, 1e-07, atol)
    else:
        passed = exact_match
    if not passed:
        raise AssertionError(f"case {case}: got {out!r}, expected {expected!r}")


class TestSolution(unittest.TestCase):
    def test_0000(self):
        check(0, [10], 55)
        print("ok 0 HEP_OK_TOKEN")
        check(1, [1], 1)
        print("ok 1 HEP_OK_TOKEN")
        check(2, [8], 21)
        print("ok 2 HEP_OK_TOKEN")
        check(3, [11], 89)
        print("ok 3 HEP_OK_TOKEN")
        check(4, [12], 144)
        print("ok 4 HEP_OK_TOKEN")
        check(5, [0], 0)
        print("ok 5 HEP_OK_TOKEN")
        check(6, [False], 0)
        print("ok 6 HEP_OK_TOKEN")
        check(7, [True], 1)
        print("ok 7 HEP_OK_TOKEN")
        check(8, [16], 987)
        print("ok 8 HEP_OK_TOKEN")
        check(9, [2], 1)
        print("ok 9 HEP_OK_TOKEN")
        check(10, [17], 1597)
        print("ok 10 HEP_OK_TOKEN")
        check(11, [15], 610)
        print("ok 11 HEP_OK_TOKEN")
        check(12, [14], 377)
        print("ok 12 HEP_OK_TOKEN")
        check(13, [63], 6557470319842)
        print("ok 13 HEP_OK_TOKEN")
        check(14, [64], 10610209857723)
        print("ok 14 HEP_OK_TOKEN")
        check(15, [13], 233)
        print("ok 15 HEP_OK_TOKEN")
        check(16, [3], 2)
        print("ok 16 HEP_OK_TOKEN")
        check(17, [71], 308061521170129)
        print("ok 17 HEP_OK_TOKEN")
        check(18, [72], 498454011879264)
        print("ok 18 HEP_OK_TOKEN")
        check(19, [70], 190392490709135)
        print("ok 19 HEP_OK_TOKEN")
        check(20, [35], 9227465)
        print("ok 20 HEP_OK_TOKEN")
        check(21, [62], 4052739537881)
        print("ok 21 HEP_OK_TOKEN")
        check(22, [69], 117669030460994)
        print("ok 22 HEP_OK_TOKEN")
        check(23, [36], 14930352)
        print("ok 23 HEP_OK_TOKEN")
        check(24, [34], 5702887)
        print("ok 24 HEP_OK_TOKEN")
        check(25, [61], 2504730781961)
        print("ok 25 HEP_OK_TOKEN")
        check(26, [67], 44945570212853)
        print("ok 26 HEP_OK_TOKEN")
        check(27, [4], 3)
        print("ok 27 HEP_OK_TOKEN")
        check(28, [5], 5)
        print("ok 28 HEP_OK_TOKEN")
        check(29, [66], 27777890035288)
        print("ok 29 HEP_OK_TOKEN")
        check(30, [65], 17167680177565)
        print("ok 30 HEP_OK_TOKEN")
        check(31, [74], 1304969544928657)
        print("ok 31 HEP_OK_TOKEN")
        check(32, [73], 806515533049393)
        print("ok 32 HEP_OK_TOKEN")
        check(33, [75], 2111485077978050)
        print("ok 33 HEP_OK_TOKEN")
        check(34, [44], 701408733)
        print("ok 34 HEP_OK_TOKEN")
        check(35, [28], 317811)
        print("ok 35 HEP_OK_TOKEN")
        check(36, [18], 2584)
        print("ok 36 HEP_OK_TOKEN")
        check(37, [6], 8)
        print("ok 37 HEP_OK_TOKEN")
        check(38, [45], 1134903170)
        print("ok 38 HEP_OK_TOKEN")
        check(39, [68], 72723460248141)
        print("ok 39 HEP_OK_TOKEN")
        check(40, [29], 514229)
        print("ok 40 HEP_OK_TOKEN")
        check(41, [7], 13)
        print("ok 41 HEP_OK_TOKEN")
        check(42, [27], 196418)
        print("ok 42 HEP_OK_TOKEN")
        check(43, [86], 420196140727489673)
        print("ok 43 HEP_OK_TOKEN")
        check(44, [60], 1548008755920)
        print("ok 44 HEP_OK_TOKEN")


if __name__ == "__main__":
    unittest.main()
