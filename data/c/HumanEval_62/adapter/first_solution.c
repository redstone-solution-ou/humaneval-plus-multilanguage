#include <stddef.h>
#include <stdlib.h>

/*
 * Return the derivative of a polynomial.
 *
 * xs holds the n coefficients of the polynomial
 *     xs[0] + xs[1] * x + xs[2] * x^2 + ...
 * The result holds the coefficients of its derivative in the same form.
 *
 * The result is an array allocated with malloc, and its length is stored in
 * *out_len. The caller must free it. If the derivative has no coefficients
 * (n is 0 or 1), *out_len is set to 0 and the result may be NULL.
 *
 * Examples:
 *     derivative((double[]){3, 1, 2, 4, 5}, 5, &len)
 *         returns {1, 4, 12, 20} and sets len to 4
 *     derivative((double[]){1, 2, 3}, 3, &len)
 *         returns {2, 6} and sets len to 2
 */
double *derivative(const double *xs, size_t n, size_t *out_len)
{
    *out_len = 0;
    if (n <= 1) {
        return NULL;
    }

    double *result = malloc((n - 1) * sizeof *result);
    if (result == NULL) {
        return NULL;
    }
    for (size_t i = 1; i < n; i++) {
        result[i - 1] = (double)i * xs[i];
    }
    *out_len = n - 1;
    return result;
}
