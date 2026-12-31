import math
import sys
import unittest

from solution import prime_fib

if hasattr(sys, "set_int_max_str_digits"):
    sys.set_int_max_str_digits(0)
CANDIDATE = prime_fib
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
        check(0, [1], 2)
        print("ok 0 HEP_OK_TOKEN")
        check(1, [2], 3)
        print("ok 1 HEP_OK_TOKEN")
        check(2, [3], 5)
        print("ok 2 HEP_OK_TOKEN")
        check(3, [4], 13)
        print("ok 3 HEP_OK_TOKEN")
        check(4, [5], 89)
        print("ok 4 HEP_OK_TOKEN")
        check(5, [6], 233)
        print("ok 5 HEP_OK_TOKEN")
        check(6, [7], 1597)
        print("ok 6 HEP_OK_TOKEN")
        check(7, [8], 28657)
        print("ok 7 HEP_OK_TOKEN")
        check(8, [9], 514229)
        print("ok 8 HEP_OK_TOKEN")
        check(9, [10], 433494437)
        print("ok 9 HEP_OK_TOKEN")
        check(10, [11], 2971215073)
        print("ok 10 HEP_OK_TOKEN")
        check(11, [12], 99194853094755497)
        print("ok 11 HEP_OK_TOKEN")


if __name__ == "__main__":
    unittest.main()
