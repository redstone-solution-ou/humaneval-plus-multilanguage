import math


def poly(xs: list, x: float):
    """
    Evaluates polynomial with coefficients xs at point x.
    return xs[0] + xs[1] * x + xs[1] * x^2 + .... xs[n] * x^n
    """
    return sum([coeff * math.pow(x, i) for i, coeff in enumerate(xs)])


def find_zero(xs: list):
    """ xs are coefficients of a polynomial.
    find_zero find x such that poly(x) = 0.
    find_zero returns only only zero point, even if there are many.
    Moreover, find_zero only takes list xs having even number of coefficients
    and largest non zero coefficient as it guarantees
    a solution.
    >>> round(find_zero([1, 2]), 2) # f(x) = 1 + 2x
    -0.5
    >>> round(find_zero([-6, 11, -6, 1]), 2) # (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
    1.0
    """
    def value(coeffs, x):
        # Left-to-right sum in doubles (no compensated summation).
        total = 0.0
        for i, coeff in enumerate(coeffs):
            total = total + coeff * math.pow(x, i)
        return total

    tol = 1e-5

    # Newton's method from 0: it converges to a root of small magnitude,
    # where the polynomial is evaluated accurately.
    dxs = [xs[i] * i for i in range(1, len(xs))]
    x = 0.0
    try:
        for _ in range(1000):
            fx = value(xs, x)
            if abs(fx) < tol:
                return x
            dfx = value(dxs, x)
            if dfx == 0:
                break
            x = x - fx / dfx
    except OverflowError:
        pass

    # Fallback: bisection on a slowly growing interval that brackets a root.
    lo, hi = -1e-3, 1e-3
    f_lo, f_hi = value(xs, lo), value(xs, hi)
    while (f_lo > 0 and f_hi > 0) or (f_lo < 0 and f_hi < 0):
        lo *= 1.25
        hi *= 1.25
        f_lo, f_hi = value(xs, lo), value(xs, hi)

    if f_lo == 0:
        return lo
    if f_hi == 0:
        return hi

    # Bisect down to floating-point resolution.
    while True:
        mid = (lo + hi) / 2.0
        if mid == lo or mid == hi:
            break
        f_mid = value(xs, mid)
        if f_mid == 0:
            return mid
        if (f_mid > 0) == (f_lo > 0):
            lo, f_lo = mid, f_mid
        else:
            hi, f_hi = mid, f_mid

    return lo if abs(f_lo) < abs(f_hi) else hi
