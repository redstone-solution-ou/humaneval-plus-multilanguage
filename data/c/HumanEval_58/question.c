#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Return the sorted unique common elements of two arrays.
 *
 * l1 holds l1_len elements and l2 holds l2_len elements; neither array is
 * modified. The result is in ascending order, without duplicates, in a buffer
 * allocated with malloc, and its length is stored in *out_len. The caller
 * frees the buffer. When there are no common elements, *out_len is 0 and the
 * returned pointer may be NULL.
 *
 * Examples:
 *   common((int64_t[]){1, 4, 3, 34, 653, 2, 5}, 7,
 *          (int64_t[]){5, 7, 1, 5, 9, 653, 121}, 7, &n)
 *     returns {1, 5, 653}, n == 3
 *   common((int64_t[]){5, 3, 2, 8}, 4, (int64_t[]){3, 2}, 2, &n)
 *     returns {2, 3}, n == 2
 */
int64_t *common(const int64_t *l1, size_t l1_len, const int64_t *l2, size_t l2_len, size_t *out_len)
{
    (void)l1;
    (void)l1_len;
    (void)l2;
    (void)l2_len;
    (void)out_len;
    abort();
}
