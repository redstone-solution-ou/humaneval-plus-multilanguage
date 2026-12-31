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
    (void)n;
    *out_len = 0;
    return NULL;
}
