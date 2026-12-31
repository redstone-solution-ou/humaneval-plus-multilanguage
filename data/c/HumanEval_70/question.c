#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Given an array of integers, return its items in strange order.
 *
 * Strange sorting is when you start with the minimum value, then take the
 * maximum of the remaining integers, then the minimum, and so on.
 *
 * lst:     the input array of len items; it must not be modified.
 *          When len is 0, lst is not read.
 * out_len: receives the number of items of the result.
 *
 * Returns a new array allocated with malloc, which the caller must free.
 * When the result is empty, *out_len is 0 and the returned pointer may be
 * NULL.
 *
 * Examples:
 *   strange_sort_list((int64_t[]){1, 2, 3, 4}, 4, &n)
 *       returns {1, 4, 2, 3} and sets n to 4
 *   strange_sort_list((int64_t[]){5, 5, 5, 5}, 4, &n)
 *       returns {5, 5, 5, 5} and sets n to 4
 *   strange_sort_list(NULL, 0, &n)
 *       returns an empty array and sets n to 0
 */
int64_t *strange_sort_list(const int64_t *lst, size_t len, size_t *out_len)
{
    (void)lst;
    (void)len;
    (void)out_len;
    abort();
}
