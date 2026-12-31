#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Returns a new array l' with the same length as the array l of n elements,
 * such that l' is identical to l at the indices that are not divisible by
 * three, while its values at the indices that are divisible by three are the
 * values of l at those same indices, but sorted in ascending order.
 *
 * Indices start at 0. The input array is not modified.
 *
 * The result is allocated with malloc, and its length is stored in *out_len.
 * The caller must free it. When n is 0, *out_len is set to 0 and the returned
 * pointer may be NULL.
 *
 * Examples:
 *   size_t len;
 *   sort_third((int64_t[]){1, 2, 3}, 3, &len)
 *     returns {1, 2, 3}, len == 3
 *   sort_third((int64_t[]){5, 6, 3, 4, 8, 9, 2}, 7, &len)
 *     returns {2, 6, 3, 4, 8, 9, 5}, len == 7
 */
int64_t *sort_third(const int64_t *l, size_t n, size_t *out_len)
{
    (void)l;
    (void)n;
    *out_len = 0;
    return NULL;
}
