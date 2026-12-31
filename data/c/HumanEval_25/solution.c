#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Return the prime factors of the integer n, in order from smallest to largest.
 *
 * Each factor is listed as many times as it appears in the factorization, so
 * that n is equal to the product of all the factors.
 *
 * The result is an array allocated with malloc, and its length is stored in
 * *out_len. The caller must free the array.
 *
 * Examples:
 *   factorize(8, &len)  returns {2, 2, 2} and sets len to 3
 *   factorize(25, &len) returns {5, 5} and sets len to 2
 *   factorize(70, &len) returns {2, 5, 7} and sets len to 3
 */
int64_t *factorize(int64_t n, size_t *out_len)
{
    /* An int64_t has at most 62 prime factors, because each one is >= 2. */
    int64_t *factors = malloc(64 * sizeof *factors);
    size_t len = 0;

    *out_len = 0;
    if (factors == NULL) {
        return NULL;
    }
    for (int64_t p = 2; p <= n / p; p += (p == 2) ? 1 : 2) {
        while (n % p == 0) {
            factors[len++] = p;
            n /= p;
        }
    }
    if (n > 1) {
        factors[len++] = n;
    }
    *out_len = len;
    return factors;
}
