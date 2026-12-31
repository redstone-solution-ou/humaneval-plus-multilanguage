#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Write a function which sorts the given array of integers
 * in ascending order according to the sum of their digits.
 * Note: if there are several items with similar sum of their digits,
 * order them based on their index in the original array.
 *
 * nums holds nums_len integers and must not be modified.
 * Returns a newly allocated array with the sorted integers and stores its
 * length in *out_len. The caller must free() the returned array.
 * If the result is empty, *out_len is 0 and the returned pointer may be NULL.
 *
 * For example:
 *   order_by_points((int64_t[]){1, 11, -1, -11, -12}, 5, &out_len)
 *     returns {-1, -11, 1, -12, 11}, with out_len == 5
 *   order_by_points(NULL, 0, &out_len)
 *     returns an empty array, with out_len == 0
 */
int64_t *order_by_points(const int64_t *nums, size_t nums_len, size_t *out_len)
{
    (void)nums;
    (void)nums_len;
    *out_len = 0;
    return NULL;
}
