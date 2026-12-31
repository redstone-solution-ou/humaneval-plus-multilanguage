#include <math.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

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

/* Horner evaluation of the n double coefficients c at x. */
static double fz_horner(const double *c, size_t n, double x)
{
    double sum = 0.0;
    for (size_t i = n; i-- > 0;) {
        sum = sum * x + c[i];
    }
    return sum;
}

/* Bisects c on [lo, hi], whose ends have values of different signs. */
static double fz_bisect(const double *c, size_t n, double lo, double hi)
{
    double flo = fz_horner(c, n, lo);
    if (flo == 0.0) {
        return lo;
    }
    for (;;) {
        double mid = lo + (hi - lo) / 2.0;
        if (!(mid > lo && mid < hi)) {
            break;
        }
        double fmid = fz_horner(c, n, mid);
        if (fmid == 0.0) {
            return mid;
        }
        if ((fmid > 0.0) == (flo > 0.0)) {
            lo = mid;
        } else {
            hi = mid;
        }
    }
    double fl = fabs(fz_horner(c, n, lo));
    double fh = fabs(fz_horner(c, n, hi));
    return fl <= fh ? lo : hi;
}

/*
 * Stores in roots (room for n values) the real points where the polynomial c
 * changes sign, in increasing order, and returns their count. The polynomial
 * is monotonic between the zeros of its derivative, so each such interval
 * holds at most one sign change. Returns 0 if the memory is exhausted.
 */
static size_t fz_roots(const double *c, size_t n, double *roots)
{
    while (n > 0 && c[n - 1] == 0.0) {
        n--;
    }
    if (n < 2) {
        return 0;
    }
    if (n == 2) {
        roots[0] = -c[0] / c[1];
        return 1;
    }

    double *d = malloc((n - 1) * sizeof *d);
    double *points = malloc((n + 1) * sizeof *points);
    if (d == NULL || points == NULL) {
        free(d);
        free(points);
        return 0;
    }
    for (size_t i = 1; i < n; i++) {
        d[i - 1] = c[i] * (double)i;
    }

    /* Cauchy bound: all the zeros are in [-bound, bound]. */
    double bound = 0.0;
    for (size_t i = 0; i + 1 < n; i++) {
        bound = fmax(bound, fabs(c[i] / c[n - 1]));
    }
    bound += 1.0;

    size_t count = 0;
    points[count++] = -bound;
    size_t critical = fz_roots(d, n - 1, points + 1);
    for (size_t i = 0; i < critical; i++) {
        double p = points[1 + i];
        if (p > points[count - 1] && p < bound) {
            points[count++] = p;
        }
    }
    points[count++] = bound;

    size_t found = 0;
    for (size_t i = 0; i + 1 < count; i++) {
        double fa = fz_horner(c, n, points[i]);
        double fb = fz_horner(c, n, points[i + 1]);
        if (fa == 0.0 || fb == 0.0 || (fa > 0.0) != (fb > 0.0)) {
            double r = fb == 0.0 ? points[i + 1]
                                 : fz_bisect(c, n, points[i], points[i + 1]);
            if (found == 0 || r > roots[found - 1]) {
                roots[found++] = r;
            }
        }
    }
    free(d);
    free(points);
    return found;
}

/*
 * xs holds the n coefficients of a polynomial, constant term first.
 * find_zero finds x such that poly(xs, n, x) = 0.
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
    if (n == 0) {
        return 0.0;
    }
    /* The candidates: the sign changes, and the zeros of the derivative
       (a zero of even multiplicity is one of them). */
    double *c = malloc(n * sizeof *c);
    double *d = malloc(n * sizeof *d);
    double *candidates = malloc(2 * n * sizeof *candidates);
    double best = 0.0;
    if (c != NULL && d != NULL && candidates != NULL) {
        for (size_t i = 0; i < n; i++) {
            c[i] = (double)xs[i];
            d[i] = i + 1 < n ? (double)xs[i + 1] * (double)(i + 1) : 0.0;
        }
        size_t count = fz_roots(c, n, candidates);
        count += fz_roots(d, n - 1, candidates + count);

        /* Keep the candidate with the smallest value of poly, with its
           neighbouring doubles: some zeros are badly conditioned. */
        double best_abs = fabs(poly(xs, n, best));
        for (size_t i = 0; i < count; i++) {
            double tries[3] = {candidates[i],
                               nextafter(candidates[i], -INFINITY),
                               nextafter(candidates[i], INFINITY)};
            for (size_t j = 0; j < 3; j++) {
                double value = fabs(poly(xs, n, tries[j]));
                if (value < best_abs) {
                    best_abs = value;
                    best = tries[j];
                }
            }
        }
    }
    free(c);
    free(d);
    free(candidates);
    return best;
}
