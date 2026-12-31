import math
import sys
import unittest

from solution import is_multiply_prime

if hasattr(sys, "set_int_max_str_digits"):
    sys.set_int_max_str_digits(0)
CANDIDATE = is_multiply_prime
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
        check(0, [5], False)
        print("ok 0 HEP_OK_TOKEN")
        check(1, [30], True)
        print("ok 1 HEP_OK_TOKEN")
        check(2, [8], True)
        print("ok 2 HEP_OK_TOKEN")
        check(3, [10], False)
        print("ok 3 HEP_OK_TOKEN")
        check(4, [33], False)
        print("ok 4 HEP_OK_TOKEN")
        check(5, [49], False)
        print("ok 5 HEP_OK_TOKEN")
        check(6, [77], False)
        print("ok 6 HEP_OK_TOKEN")
        check(7, [91], False)
        print("ok 7 HEP_OK_TOKEN")
        check(8, [99], True)
        print("ok 8 HEP_OK_TOKEN")
        check(9, [6], False)
        print("ok 9 HEP_OK_TOKEN")
        check(10, [90], False)
        print("ok 10 HEP_OK_TOKEN")
        check(11, [98], True)
        print("ok 11 HEP_OK_TOKEN")
        check(12, [25], False)
        print("ok 12 HEP_OK_TOKEN")
        check(13, [21], False)
        print("ok 13 HEP_OK_TOKEN")
        check(14, [48], False)
        print("ok 14 HEP_OK_TOKEN")
        check(15, [20], True)
        print("ok 15 HEP_OK_TOKEN")
        check(16, [22], False)
        print("ok 16 HEP_OK_TOKEN")
        check(17, [32], False)
        print("ok 17 HEP_OK_TOKEN")
        check(18, [26], False)
        print("ok 18 HEP_OK_TOKEN")
        check(19, [78], True)
        print("ok 19 HEP_OK_TOKEN")
        check(20, [19], False)
        print("ok 20 HEP_OK_TOKEN")
        check(21, [47], False)
        print("ok 21 HEP_OK_TOKEN")
        check(22, [31], False)
        print("ok 22 HEP_OK_TOKEN")
        check(23, [29], False)
        print("ok 23 HEP_OK_TOKEN")
        check(24, [-98], False)
        print("ok 24 HEP_OK_TOKEN")
        check(25, [-37], False)
        print("ok 25 HEP_OK_TOKEN")
        check(26, [-38], False)
        print("ok 26 HEP_OK_TOKEN")
        check(27, [28], True)
        print("ok 27 HEP_OK_TOKEN")
        check(28, [18], True)
        print("ok 28 HEP_OK_TOKEN")
        check(29, [23], False)
        print("ok 29 HEP_OK_TOKEN")
        check(30, [-92], False)
        print("ok 30 HEP_OK_TOKEN")
        check(31, [-2], False)
        print("ok 31 HEP_OK_TOKEN")
        check(32, [57], False)
        print("ok 32 HEP_OK_TOKEN")
        check(33, [-99], False)
        print("ok 33 HEP_OK_TOKEN")
        check(34, [58], False)
        print("ok 34 HEP_OK_TOKEN")
        check(35, [56], False)
        print("ok 35 HEP_OK_TOKEN")
        check(36, [-1], False)
        print("ok 36 HEP_OK_TOKEN")
        check(37, [92], True)
        print("ok 37 HEP_OK_TOKEN")
        check(38, [1], False)
        print("ok 38 HEP_OK_TOKEN")
        check(39, [-80], False)
        print("ok 39 HEP_OK_TOKEN")
        check(40, [34], False)
        print("ok 40 HEP_OK_TOKEN")
        check(41, [-75], False)
        print("ok 41 HEP_OK_TOKEN")
        check(42, [-100], False)
        print("ok 42 HEP_OK_TOKEN")
        check(43, [-95], False)
        print("ok 43 HEP_OK_TOKEN")
        check(44, [16], False)
        print("ok 44 HEP_OK_TOKEN")
        check(45, [-94], False)
        print("ok 45 HEP_OK_TOKEN")
        check(46, [17], False)
        print("ok 46 HEP_OK_TOKEN")
        check(47, [59], False)
        print("ok 47 HEP_OK_TOKEN")
        check(48, [-7], False)
        print("ok 48 HEP_OK_TOKEN")
        check(49, [93], False)
        print("ok 49 HEP_OK_TOKEN")

    def test_0001(self):
        check(50, [-82], False)
        print("ok 50 HEP_OK_TOKEN")
        check(51, [-15], False)
        print("ok 51 HEP_OK_TOKEN")
        check(52, [-81], False)
        print("ok 52 HEP_OK_TOKEN")
        check(53, [-96], False)
        print("ok 53 HEP_OK_TOKEN")
        check(54, [-74], False)
        print("ok 54 HEP_OK_TOKEN")
        check(55, [2], False)
        print("ok 55 HEP_OK_TOKEN")
        check(56, [3], False)
        print("ok 56 HEP_OK_TOKEN")
        check(57, [7], False)
        print("ok 57 HEP_OK_TOKEN")
        check(58, [97], False)
        print("ok 58 HEP_OK_TOKEN")
        check(59, [42], True)
        print("ok 59 HEP_OK_TOKEN")
        check(60, [-101], False)
        print("ok 60 HEP_OK_TOKEN")
        check(61, [43], False)
        print("ok 61 HEP_OK_TOKEN")
        check(62, [44], True)
        print("ok 62 HEP_OK_TOKEN")
        check(63, [45], True)
        print("ok 63 HEP_OK_TOKEN")
        check(64, [-56], False)
        print("ok 64 HEP_OK_TOKEN")
        check(65, [60], False)
        print("ok 65 HEP_OK_TOKEN")
        check(66, [-55], False)
        print("ok 66 HEP_OK_TOKEN")
        check(67, [46], False)
        print("ok 67 HEP_OK_TOKEN")
        check(68, [62], False)
        print("ok 68 HEP_OK_TOKEN")
        check(69, [55], False)
        print("ok 69 HEP_OK_TOKEN")
        check(70, [61], False)
        print("ok 70 HEP_OK_TOKEN")
        check(71, [41], False)
        print("ok 71 HEP_OK_TOKEN")
        check(72, [40], False)
        print("ok 72 HEP_OK_TOKEN")
        check(73, [-57], False)
        print("ok 73 HEP_OK_TOKEN")
        check(74, [63], True)
        print("ok 74 HEP_OK_TOKEN")
        check(75, [-102], False)
        print("ok 75 HEP_OK_TOKEN")
        check(76, [52], True)
        print("ok 76 HEP_OK_TOKEN")
        check(77, [-72], False)
        print("ok 77 HEP_OK_TOKEN")
        check(78, [-97], False)
        print("ok 78 HEP_OK_TOKEN")
        check(79, [94], False)
        print("ok 79 HEP_OK_TOKEN")
        check(80, [12], True)
        print("ok 80 HEP_OK_TOKEN")
        check(81, [89], False)
        print("ok 81 HEP_OK_TOKEN")
        check(82, [53], False)
        print("ok 82 HEP_OK_TOKEN")
        check(83, [0], False)
        print("ok 83 HEP_OK_TOKEN")
        check(84, [64], False)
        print("ok 84 HEP_OK_TOKEN")
        check(85, [-58], False)
        print("ok 85 HEP_OK_TOKEN")
        check(86, [65], False)
        print("ok 86 HEP_OK_TOKEN")
        check(87, [-71], False)
        print("ok 87 HEP_OK_TOKEN")
        check(88, [95], False)
        print("ok 88 HEP_OK_TOKEN")
        check(89, [35], False)
        print("ok 89 HEP_OK_TOKEN")
        check(90, [-70], False)
        print("ok 90 HEP_OK_TOKEN")
        check(91, [96], False)
        print("ok 91 HEP_OK_TOKEN")
        check(92, [-59], False)
        print("ok 92 HEP_OK_TOKEN")
        check(93, [15], False)
        print("ok 93 HEP_OK_TOKEN")
        check(94, [-33], False)
        print("ok 94 HEP_OK_TOKEN")


if __name__ == "__main__":
    unittest.main()
