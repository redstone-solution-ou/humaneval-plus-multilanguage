#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Given an array x of n positive integers, return a sorted array of all the
 * elements that do not have any even digit.
 *
 * The returned array is sorted in increasing order. An element that occurs
 * several times in x occurs as many times in the result.
 *
 * The result is allocated with malloc and its length is stored in *out_len.
 * The caller frees it with free(). When the result is empty, *out_len is 0
 * and the returned pointer may be NULL. x is not modified, and it may be
 * NULL when n is 0.
 *
 * Examples:
 *   unique_digits((int64_t[]){15, 33, 1422, 1}, 4, &len)
 *     returns {1, 15, 33}, len == 3
 *   unique_digits((int64_t[]){152, 323, 1422, 10}, 4, &len)
 *     returns an empty array, len == 0
 */
int64_t *unique_digits(const int64_t *x, size_t n, size_t *out_len)
{
    (void)x;
    (void)n;
    (void)out_len;
    abort();
}
