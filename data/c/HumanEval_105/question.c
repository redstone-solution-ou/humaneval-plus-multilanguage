#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Given an array of n integers, sort the integers that are between 1 and 9
 * inclusive, reverse the resulting array, and then replace each digit by its
 * corresponding name from
 * "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
 *
 * The input array is not modified. The number of names is stored in *out_len.
 * The returned array is allocated with malloc and the caller must free it.
 * The names themselves are string literals and must not be freed. If there
 * are no names, *out_len is set to 0 and the result may be NULL.
 *
 * For example:
 *   arr = {2, 1, 1, 4, 5, 8, 2, 3}, n = 8
 *         -> sort arr    -> {1, 1, 2, 2, 3, 4, 5, 8}
 *         -> reverse arr -> {8, 5, 4, 3, 2, 2, 1, 1}
 *   returns {"Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"},
 *   *out_len = 8
 *
 *   If the array is empty, return an empty array:
 *   n = 0
 *   *out_len = 0
 *
 *   If the array has any strange number, ignore it:
 *   arr = {1, -1, 55}, n = 3
 *         -> sort arr    -> {-1, 1, 55}
 *         -> reverse arr -> {55, 1, -1}
 *   returns {"One"}, *out_len = 1
 */
const char **by_length(const int64_t *arr, size_t n, size_t *out_len)
{
    (void)arr;
    (void)n;
    *out_len = 0;
    return NULL;
}
