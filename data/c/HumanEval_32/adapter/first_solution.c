#include <math.h>
#include <stddef.h>
#include <stdint.h>

/*
 * Evaluates the polynomial with the n coefficients xs at point x.
 * Returns xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n - 1] * x^(n - 1).
 */
double poly(const int64_t *xs, size_t n, double x)
{
    double sum = 0.0;
    for (size_t i = 0; i < n; i++) {
        sum += (double)xs[i] * pow(x, (double)i);
    }
    return sum;
}

/*
 * xs holds the n coefficients of a polynomial, constant term first.
 * find_zero finds x such that poly(xs, n, x) = 0, to within 1e-4 in
 * absolute value.
 * It returns only one zero point, even if there are many.
 * Moreover, n is always even and the leading coefficient xs[n - 1] is
 * nonzero, as this guarantees a solution.
 *
 * Examples (results rounded to 2 decimals):
 *   find_zero((int64_t[]){1, 2}, 2)            => -0.5  // f(x) = 1 + 2x
 *   find_zero((int64_t[]){-6, 11, -6, 1}, 4)   => 1.0
 *       // (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
 */
double find_zero(const int64_t *xs, size_t n)
{
    double lo = -1.0, hi = 1.0;
    double flo = poly(xs, n, lo);
    double fhi = poly(xs, n, hi);

    /* Widen the interval until the signs at its ends differ. */
    while (flo != 0.0 && fhi != 0.0 && (flo > 0.0) == (fhi > 0.0)) {
        lo *= 2.0;
        hi *= 2.0;
        flo = poly(xs, n, lo);
        fhi = poly(xs, n, hi);
    }

    /* Bisect down to adjacent doubles, keeping the best point seen. */
    double best = fabs(flo) <= fabs(fhi) ? lo : hi;
    double best_abs = fmin(fabs(flo), fabs(fhi));
    while (best_abs > 0.0) {
        double mid = lo + (hi - lo) / 2.0;
        if (mid <= lo || mid >= hi) {
            break;
        }
        double fmid = poly(xs, n, mid);
        if (fabs(fmid) < best_abs) {
            best_abs = fabs(fmid);
            best = mid;
        }
        if ((fmid > 0.0) == (flo > 0.0)) {
            lo = mid;
        } else {
            hi = mid;
        }
    }
    return best;
}
