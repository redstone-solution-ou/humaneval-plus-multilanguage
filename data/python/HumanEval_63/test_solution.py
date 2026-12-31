import math
import sys
import unittest

from solution import fibfib

if hasattr(sys, "set_int_max_str_digits"):
    sys.set_int_max_str_digits(0)
CANDIDATE = fibfib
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
        check(0, [2], 1)
        print("ok 0 HEP_OK_TOKEN")
        check(1, [1], 0)
        print("ok 1 HEP_OK_TOKEN")
        check(2, [5], 4)
        print("ok 2 HEP_OK_TOKEN")
        check(3, [8], 24)
        print("ok 3 HEP_OK_TOKEN")
        check(4, [10], 81)
        print("ok 4 HEP_OK_TOKEN")
        check(5, [12], 274)
        print("ok 5 HEP_OK_TOKEN")
        check(6, [14], 927)
        print("ok 6 HEP_OK_TOKEN")
        check(7, [20], 35890)
        print("ok 7 HEP_OK_TOKEN")
        check(8, [0], 0)
        print("ok 8 HEP_OK_TOKEN")
        check(9, [15], 1705)
        print("ok 9 HEP_OK_TOKEN")
        check(10, [23], 223317)
        print("ok 10 HEP_OK_TOKEN")
        check(11, [21], 66012)
        print("ok 11 HEP_OK_TOKEN")
        check(12, [25], 755476)
        print("ok 12 HEP_OK_TOKEN")
        check(13, [13], 504)
        print("ok 13 HEP_OK_TOKEN")
        check(14, [19], 19513)
        print("ok 14 HEP_OK_TOKEN")
        check(15, [57], 222332455004452)
        print("ok 15 HEP_OK_TOKEN")
        check(16, [22], 121415)
        print("ok 16 HEP_OK_TOKEN")
        check(17, [24], 410744)
        print("ok 17 HEP_OK_TOKEN")
        check(18, [56], 120879712950776)
        print("ok 18 HEP_OK_TOKEN")
        check(19, [18], 10609)
        print("ok 19 HEP_OK_TOKEN")
        check(20, [False], 0)
        print("ok 20 HEP_OK_TOKEN")
        check(21, [True], 0)
        print("ok 21 HEP_OK_TOKEN")
        check(22, [58], 408933139743937)
        print("ok 22 HEP_OK_TOKEN")
        check(23, [11], 149)
        print("ok 23 HEP_OK_TOKEN")
        check(24, [26], 1389537)
        print("ok 24 HEP_OK_TOKEN")
        check(25, [60], 1383410902447554)
        print("ok 25 HEP_OK_TOKEN")
        check(26, [4], 2)
        print("ok 26 HEP_OK_TOKEN")
        check(27, [59], 752145307699165)
        print("ok 27 HEP_OK_TOKEN")
        check(28, [16], 3136)
        print("ok 28 HEP_OK_TOKEN")
        check(29, [27], 2555757)
        print("ok 29 HEP_OK_TOKEN")
        check(30, [28], 4700770)
        print("ok 30 HEP_OK_TOKEN")
        check(31, [3], 1)
        print("ok 31 HEP_OK_TOKEN")
        check(32, [17], 5768)
        print("ok 32 HEP_OK_TOKEN")
        check(33, [61], 2544489349890656)
        print("ok 33 HEP_OK_TOKEN")
        check(34, [62], 4680045560037375)
        print("ok 34 HEP_OK_TOKEN")
        check(35, [29], 8646064)
        print("ok 35 HEP_OK_TOKEN")
        check(36, [30], 15902591)
        print("ok 36 HEP_OK_TOKEN")
        check(37, [31], 29249425)
        print("ok 37 HEP_OK_TOKEN")
        check(38, [32], 53798080)
        print("ok 38 HEP_OK_TOKEN")
        check(39, [48], 922906855808)
        print("ok 39 HEP_OK_TOKEN")
        check(40, [47], 501774317241)
        print("ok 40 HEP_OK_TOKEN")
        check(41, [46], 272809183135)
        print("ok 41 HEP_OK_TOKEN")
        check(42, [55], 65720971788709)
        print("ok 42 HEP_OK_TOKEN")
        check(43, [49], 1697490356184)
        print("ok 43 HEP_OK_TOKEN")
        check(44, [50], 3122171529233)
        print("ok 44 HEP_OK_TOKEN")
        check(45, [51], 5742568741225)
        print("ok 45 HEP_OK_TOKEN")
        check(46, [52], 10562230626642)
        print("ok 46 HEP_OK_TOKEN")
        check(47, [53], 19426970897100)
        print("ok 47 HEP_OK_TOKEN")
        check(48, [54], 35731770264967)
        print("ok 48 HEP_OK_TOKEN")
        check(49, [33], 98950096)
        print("ok 49 HEP_OK_TOKEN")

    def test_0001(self):
        check(50, [73], 3814116544533214284)
        print("ok 50 HEP_OK_TOKEN")
        check(51, [34], 181997601)
        print("ok 51 HEP_OK_TOKEN")
        check(52, [63], 8607945812375585)
        print("ok 52 HEP_OK_TOKEN")
        check(53, [45], 148323355432)
        print("ok 53 HEP_OK_TOKEN")
        check(54, [72], 2073693258389777176)
        print("ok 54 HEP_OK_TOKEN")
        check(55, [98], 15762679542071167858843489)
        print("ok 55 HEP_OK_TOKEN")
        check(56, [100], 53324762928098149064722658)
        print("ok 56 HEP_OK_TOKEN")
        check(57, [97], 8569995677610263592944752)
        print("ok 57 HEP_OK_TOKEN")
        check(58, [71], 1127444240280152749)
        print("ok 58 HEP_OK_TOKEN")
        check(59, [43], 43844049029)
        print("ok 59 HEP_OK_TOKEN")
        check(60, [9], 44)
        print("ok 60 HEP_OK_TOKEN")
        check(61, [35], 334745777)
        print("ok 61 HEP_OK_TOKEN")
        check(62, [44], 80641778674)
        print("ok 62 HEP_OK_TOKEN")
        check(63, [99], 28992087708416717612934417)
        print("ok 63 HEP_OK_TOKEN")
        check(64, [102], 180396380815100901214157639)
        print("ok 64 HEP_OK_TOKEN")


if __name__ == "__main__":
    unittest.main()
