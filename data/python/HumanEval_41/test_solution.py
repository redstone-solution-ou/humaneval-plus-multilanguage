import math
import sys
import unittest

from solution import car_race_collision

if hasattr(sys, "set_int_max_str_digits"):
    sys.set_int_max_str_digits(0)
CANDIDATE = car_race_collision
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
        check(0, [2], 4)
        print("ok 0 HEP_OK_TOKEN")
        check(1, [3], 9)
        print("ok 1 HEP_OK_TOKEN")
        check(2, [4], 16)
        print("ok 2 HEP_OK_TOKEN")
        check(3, [8], 64)
        print("ok 3 HEP_OK_TOKEN")
        check(4, [10], 100)
        print("ok 4 HEP_OK_TOKEN")
        check(5, [5], 25)
        print("ok 5 HEP_OK_TOKEN")
        check(6, [6], 36)
        print("ok 6 HEP_OK_TOKEN")
        check(7, [12], 144)
        print("ok 7 HEP_OK_TOKEN")
        check(8, [15], 225)
        print("ok 8 HEP_OK_TOKEN")
        check(9, [20], 400)
        print("ok 9 HEP_OK_TOKEN")
        check(10, [1], 1)
        print("ok 10 HEP_OK_TOKEN")
        check(11, [25], 625)
        print("ok 11 HEP_OK_TOKEN")
        check(12, [7], 49)
        print("ok 12 HEP_OK_TOKEN")
        check(13, [100], 10000)
        print("ok 13 HEP_OK_TOKEN")
        check(14, [500], 250000)
        print("ok 14 HEP_OK_TOKEN")
        check(15, [24], 576)
        print("ok 15 HEP_OK_TOKEN")
        check(16, [101], 10201)
        print("ok 16 HEP_OK_TOKEN")
        check(17, [14], 196)
        print("ok 17 HEP_OK_TOKEN")
        check(18, [99], 9801)
        print("ok 18 HEP_OK_TOKEN")
        check(19, [23], 529)
        print("ok 19 HEP_OK_TOKEN")
        check(20, [19], 361)
        print("ok 20 HEP_OK_TOKEN")
        check(21, [47], 2209)
        print("ok 21 HEP_OK_TOKEN")
        check(22, [48], 2304)
        print("ok 22 HEP_OK_TOKEN")
        check(23, [46], 2116)
        print("ok 23 HEP_OK_TOKEN")
        check(24, [26], 676)
        print("ok 24 HEP_OK_TOKEN")
        check(25, [499], 249001)
        print("ok 25 HEP_OK_TOKEN")
        check(26, [27], 729)
        print("ok 26 HEP_OK_TOKEN")
        check(27, [98], 9604)
        print("ok 27 HEP_OK_TOKEN")
        check(28, [28], 784)
        print("ok 28 HEP_OK_TOKEN")
        check(29, [18], 324)
        print("ok 29 HEP_OK_TOKEN")
        check(30, [45], 2025)
        print("ok 30 HEP_OK_TOKEN")
        check(31, [498], 248004)
        print("ok 31 HEP_OK_TOKEN")
        check(32, [13], 169)
        print("ok 32 HEP_OK_TOKEN")
        check(33, [102], 10404)
        print("ok 33 HEP_OK_TOKEN")
        check(34, [11], 121)
        print("ok 34 HEP_OK_TOKEN")
        check(35, [17], 289)
        print("ok 35 HEP_OK_TOKEN")
        check(36, [501], 251001)
        print("ok 36 HEP_OK_TOKEN")
        check(37, [68], 4624)
        print("ok 37 HEP_OK_TOKEN")
        check(38, [21], 441)
        print("ok 38 HEP_OK_TOKEN")
        check(39, [30], 900)
        print("ok 39 HEP_OK_TOKEN")
        check(40, [10000], 100000000)
        print("ok 40 HEP_OK_TOKEN")
        check(41, [987654], 975460423716)
        print("ok 41 HEP_OK_TOKEN")
        check(42, [1000], 1000000)
        print("ok 42 HEP_OK_TOKEN")
        check(43, [1002], 1004004)
        print("ok 43 HEP_OK_TOKEN")
        check(44, [97], 9409)
        print("ok 44 HEP_OK_TOKEN")
        check(45, [9999], 99980001)
        print("ok 45 HEP_OK_TOKEN")
        check(46, [987653], 975458448409)
        print("ok 46 HEP_OK_TOKEN")
        check(47, [22], 484)
        print("ok 47 HEP_OK_TOKEN")
        check(48, [29], 841)
        print("ok 48 HEP_OK_TOKEN")
        check(49, [10001], 100020001)
        print("ok 49 HEP_OK_TOKEN")

    def test_0001(self):
        check(50, [16], 256)
        print("ok 50 HEP_OK_TOKEN")
        check(51, [31], 961)
        print("ok 51 HEP_OK_TOKEN")
        check(52, [9998], 99960004)
        print("ok 52 HEP_OK_TOKEN")
        check(53, [89], 7921)
        print("ok 53 HEP_OK_TOKEN")
        check(54, [44], 1936)
        print("ok 54 HEP_OK_TOKEN")
        check(55, [9997], 99940009)
        print("ok 55 HEP_OK_TOKEN")
        check(56, [1003], 1006009)
        print("ok 56 HEP_OK_TOKEN")
        check(57, [83], 6889)
        print("ok 57 HEP_OK_TOKEN")
        check(58, [43], 1849)
        print("ok 58 HEP_OK_TOKEN")
        check(59, [84], 7056)
        print("ok 59 HEP_OK_TOKEN")
        check(60, [100000], 10000000000)
        print("ok 60 HEP_OK_TOKEN")
        check(61, [1000000000], 1000000000000000000)
        print("ok 61 HEP_OK_TOKEN")
        check(62, [59], 3481)
        print("ok 62 HEP_OK_TOKEN")
        check(63, [58], 3364)
        print("ok 63 HEP_OK_TOKEN")
        check(64, [999], 998001)
        print("ok 64 HEP_OK_TOKEN")
        check(65, [987652], 975456473104)
        print("ok 65 HEP_OK_TOKEN")
        check(66, [998], 996004)
        print("ok 66 HEP_OK_TOKEN")
        check(67, [57], 3249)
        print("ok 67 HEP_OK_TOKEN")
        check(68, [997], 994009)
        print("ok 68 HEP_OK_TOKEN")
        check(69, [996], 992016)
        print("ok 69 HEP_OK_TOKEN")
        check(70, [56], 3136)
        print("ok 70 HEP_OK_TOKEN")
        check(71, [9], 81)
        print("ok 71 HEP_OK_TOKEN")
        check(72, [55], 3025)
        print("ok 72 HEP_OK_TOKEN")
        check(73, [92], 8464)
        print("ok 73 HEP_OK_TOKEN")
        check(74, [50], 2500)
        print("ok 74 HEP_OK_TOKEN")
        check(75, [42], 1764)
        print("ok 75 HEP_OK_TOKEN")
        check(76, [54], 2916)
        print("ok 76 HEP_OK_TOKEN")
        check(77, [53], 2809)
        print("ok 77 HEP_OK_TOKEN")
        check(78, [87], 7569)
        print("ok 78 HEP_OK_TOKEN")


if __name__ == "__main__":
    unittest.main()
