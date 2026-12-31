#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/**
 * Sort an array of integers in ascending order of the number of ones in
 * their binary representation. Integers with the same number of ones are
 * sorted by their decimal value, in ascending order.
 *
 * For a negative integer, count the ones in the binary representation of its
 * absolute value (for example, -5 has two ones, like 5).
 *
 * @param arr      the integers to sort; the array is not modified
 * @param n        the number of integers in arr (may be 0)
 * @param out_len  receives the number of integers in the result
 * @return a new array allocated with malloc, which the caller must free;
 *         it may be NULL when the result is empty
 *
 * Examples:
 *   sort_array((int64_t[]){1, 5, 2, 3, 4}, 5, &len)
 *       returns {1, 2, 4, 3, 5}, and len is 5
 *   sort_array((int64_t[]){-2, -3, -4, -5, -6}, 5, &len)
 *       returns {-4, -2, -6, -5, -3}, and len is 5
 *   sort_array((int64_t[]){1, 0, 2, 3, 4}, 5, &len)
 *       returns {0, 1, 2, 4, 3}, and len is 5
 */
int64_t *sort_array(const int64_t *arr, size_t n, size_t *out_len)
{
    (void)arr;
    (void)n;
    *out_len = 0;
    return NULL;
}
