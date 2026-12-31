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
    (void)xs;
    (void)n;
    return 0.0;
}
