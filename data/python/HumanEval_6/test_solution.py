import math
import sys
import unittest

from solution import parse_nested_parens

if hasattr(sys, "set_int_max_str_digits"):
    sys.set_int_max_str_digits(0)
CANDIDATE = parse_nested_parens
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
        check(0, ['(()()) ((())) () ((())()())'], [2, 3, 1, 3])
        print("ok 0 HEP_OK_TOKEN")
        check(1, ['() (()) ((())) (((())))'], [1, 2, 3, 4])
        print("ok 1 HEP_OK_TOKEN")
        check(2, ['(()(())((())))'], [4])
        print("ok 2 HEP_OK_TOKEN")
        check(3, [''], [])
        print("ok 3 HEP_OK_TOKEN")
        check(4, ['((()))'], [3])
        print("ok 4 HEP_OK_TOKEN")
        check(5, ['(())(()())'], [2])
        print("ok 5 HEP_OK_TOKEN")
        check(6, ['(())(()(()))((()()))'], [3])
        print("ok 6 HEP_OK_TOKEN")
        check(7, ['(()()(((())))(()(())))()'], [5])
        print("ok 7 HEP_OK_TOKEN")
        check(8, ['()((()))'], [3])
        print("ok 8 HEP_OK_TOKEN")
        check(9, ['(())'], [2])
        print("ok 9 HEP_OK_TOKEN")
        check(10, ['()()()'], [1])
        print("ok 10 HEP_OK_TOKEN")
        check(11, ['()(())'], [2])
        print("ok 11 HEP_OK_TOKEN")
        check(12, ['(((())(()(()))((()()))))(()(()))((()()))'], [5])
        print("ok 12 HEP_OK_TOKEN")
        check(13, ['(()()(()(())((()()(((())))(()(())))())(((()))))(()(())))()'], [8])
        print("ok 13 HEP_OK_TOKEN")
        check(14, ['((()(())(()(()))((()()))))'], [5])
        print("ok 14 HEP_OK_TOKEN")
        check(15, ['(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()'], [7])
        print("ok 15 HEP_OK_TOKEN")
        check(16, ['((()()(((())))(()(())))())((()()))'], [6])
        print("ok 16 HEP_OK_TOKEN")
        check(17, ['(()()(((())((()()(((())))(()(())))())(((()))))(()(()))))()'], [9])
        print("ok 17 HEP_OK_TOKEN")
        check(18, ['()(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()((()))'], [7])
        print("ok 18 HEP_OK_TOKEN")
        check(19, ['((()(())((()(()))((()())))))'], [6])
        print("ok 19 HEP_OK_TOKEN")
        check(20, ['((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))'], [11])
        print("ok 20 HEP_OK_TOKEN")
        check(21, ['((((((())(())))())((()()()(()(((()(()))))))))()(((())(()(()))((()()()))()))((()))()(()))()'], [10])
        print("ok 21 HEP_OK_TOKEN")
        check(22, ['()()()()()()'], [1])
        print("ok 22 HEP_OK_TOKEN")
        check(23, ['((((((()))(()()((()))))(()))))'], [8])
        print("ok 23 HEP_OK_TOKEN")
        check(24, ['(((())))'], [4])
        print("ok 24 HEP_OK_TOKEN")
        check(25, ['((()())()())'], [3])
        print("ok 25 HEP_OK_TOKEN")
        check(26, ['()()()()()'], [1])
        print("ok 26 HEP_OK_TOKEN")
        check(27, ['((((())()))()(()))(())'], [5])
        print("ok 27 HEP_OK_TOKEN")
        check(28, ['((())()()()((((())(())))))'], [6])
        print("ok 28 HEP_OK_TOKEN")
        check(29, ['(((((((()()()((()))(())()((()))((()())(())))))))()())()())'], [10])
        print("ok 29 HEP_OK_TOKEN")
        check(30, ['((((())())))(())(())'], [5])
        print("ok 30 HEP_OK_TOKEN")
        check(31, ['()(((())))'], [4])
        print("ok 31 HEP_OK_TOKEN")
        check(32, ['(((((((())))))))'], [8])
        print("ok 32 HEP_OK_TOKEN")
        check(33, ['(((((()(((()))))(()))()()())(())))()(())(())'], [9])
        print("ok 33 HEP_OK_TOKEN")
        check(34, ['((())())()()'], [3])
        print("ok 34 HEP_OK_TOKEN")
        check(35, ['((())()()((((())(())))))'], [6])
        print("ok 35 HEP_OK_TOKEN")
        check(36, ['(()(())()())'], [3])
        print("ok 36 HEP_OK_TOKEN")
        check(37, ['((((())(())))()()())((()))(())'], [5])
        print("ok 37 HEP_OK_TOKEN")
        check(38, ['((()))()()()'], [3])
        print("ok 38 HEP_OK_TOKEN")
        check(39, ['((((())())))(())'], [5])
        print("ok 39 HEP_OK_TOKEN")
        check(40, ['(((((((((((((((())))))))))))))))'], [16])
        print("ok 40 HEP_OK_TOKEN")
        check(41, ['((((((((((((())()()()))()))))(()))(())))))'], [13])
        print("ok 41 HEP_OK_TOKEN")
        check(42, ['(((((((())((((())(())))))))())))()'], [11])
        print("ok 42 HEP_OK_TOKEN")
        check(43, ['((((())((())))()(())))'], [6])
        print("ok 43 HEP_OK_TOKEN")
        check(44, ['((((((((((()))))))((()))()))))'], [11])
        print("ok 44 HEP_OK_TOKEN")
        check(45, ['(()(())())'], [3])
        print("ok 45 HEP_OK_TOKEN")
        check(46, ['()'], [1])
        print("ok 46 HEP_OK_TOKEN")
        check(47, ['((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((())))))))))))'], [22])
        print("ok 47 HEP_OK_TOKEN")
        check(48, ['((((((((()(()))))))(((()))()))))'], [10])
        print("ok 48 HEP_OK_TOKEN")
        check(49, ['((((((((((((((()))))))((()))()))))))))'], [15])
        print("ok 49 HEP_OK_TOKEN")

    def test_0001(self):
        check(50, ['((((((((((((((()))))))((()))())((((((((()(()))))))(((()))())))))))))))'], [17])
        print("ok 50 HEP_OK_TOKEN")
        check(51, ['((((())())(((((((())((((())(()))))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))))(())(())'], [19])
        print("ok 51 HEP_OK_TOKEN")
        check(52, ['((((())((()))())(())))'], [6])
        print("ok 52 HEP_OK_TOKEN")
        check(53, ['((())()())'], [3])
        print("ok 53 HEP_OK_TOKEN")
        check(54, ['()()()()()((((((((((()))))))((()))()))))()'], [11])
        print("ok 54 HEP_OK_TOKEN")
        check(55, ['((((((((((())))))((()))))(()))))'], [11])
        print("ok 55 HEP_OK_TOKEN")
        check(56, ['((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((()))))((()(((((((())))))))))())))))()((((())))))))))))'], [22])
        print("ok 56 HEP_OK_TOKEN")
        check(57, ['((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()(((((())))))))))))'], [12])
        print("ok 57 HEP_OK_TOKEN")
        check(58, ['(((((()()()((()))(())()((()))())))))(()((((((((((()))))))((())))))))'], [12])
        print("ok 58 HEP_OK_TOKEN")
        check(59, ['((((((()))(()()((())))))))'], [8])
        print("ok 59 HEP_OK_TOKEN")
        check(60, ['(((((((()))))(()))))'], [8])
        print("ok 60 HEP_OK_TOKEN")
        check(61, ['()()()()'], [1])
        print("ok 61 HEP_OK_TOKEN")
        check(62, ['(((((()()()((()))(())()((()))((()())((((((()))(()()((()))))(()))))(())))))))'], [14])
        print("ok 62 HEP_OK_TOKEN")
        check(63, ['((((((()))(()()((())(((((()()()((()))(())()((()))((()())(())))))))))))))'], [14])
        print("ok 63 HEP_OK_TOKEN")
        check(64, ['(((())((((((()(()))))))((((((((((((()))))))((())(()))())))((()))))))((()))))'], [16])
        print("ok 64 HEP_OK_TOKEN")
        check(65, ['((((((((()(())))()))(((())))()))))'], [10])
        print("ok 65 HEP_OK_TOKEN")
        check(66, ['((((((((((()))))))((()))())))((())()()))'], [11])
        print("ok 66 HEP_OK_TOKEN")
        check(67, ['(((((((())((((())(())))(((()()((())((()))(()(((((()))()())))))))((((())))((()((((((())))))))))())))))())((((()))))))'], [18])
        print("ok 67 HEP_OK_TOKEN")
        check(68, ['(((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))((((())())))(())(())((((((((()))))))((())))())))((())()()))'], [20])
        print("ok 68 HEP_OK_TOKEN")


if __name__ == "__main__":
    unittest.main()
