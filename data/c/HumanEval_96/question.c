#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Returns an array of all the prime numbers that are strictly less than the
 * non-negative integer n, in increasing order.
 *
 * The number of primes is stored in *out_len. The array is allocated with
 * malloc, and the caller must release it with free(). When there are no such
 * primes, *out_len is set to 0 and the function may return NULL.
 *
 * For example:
 *   count_up_to(5, &len)  => {2, 3}, len = 2
 *   count_up_to(11, &len) => {2, 3, 5, 7}, len = 4
 *   count_up_to(0, &len)  => {}, len = 0
 *   count_up_to(20, &len) => {2, 3, 5, 7, 11, 13, 17, 19}, len = 8
 *   count_up_to(1, &len)  => {}, len = 0
 *   count_up_to(18, &len) => {2, 3, 5, 7, 11, 13, 17}, len = 7
 */
int64_t *count_up_to(int64_t n, size_t *out_len)
{
    (void)n;
    *out_len = 0;
    return NULL;
}
