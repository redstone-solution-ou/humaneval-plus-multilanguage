#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

static int compare_int64(const void *a, const void *b)
{
    int64_t x = *(const int64_t *)a;
    int64_t y = *(const int64_t *)b;
    return (x > y) - (x < y);
}

/*
 * Given an array arr of arr_len integers and a count k, return a new array,
 * sorted in ascending order, that holds the k largest numbers in arr.
 *
 * The result is allocated with malloc and its length (k) is stored in
 * *out_len. The caller frees it with free(). When k is 0, *out_len is 0 and
 * the returned pointer may be NULL. The input array is not modified.
 *
 * Example 1:
 *
 *     Input: arr = {-3, -4, 5}, arr_len = 3, k = 3
 *     Output: {-4, -3, 5}, *out_len = 3
 *
 * Example 2:
 *
 *     Input: arr = {4, -4, 4}, arr_len = 3, k = 2
 *     Output: {4, 4}, *out_len = 2
 *
 * Example 3:
 *
 *     Input: arr = {-3, 2, 1, 2, -1, -2, 1}, arr_len = 7, k = 1
 *     Output: {2}, *out_len = 1
 *
 * Note:
 *     1. arr_len is in the range [1, 1000].
 *     2. The elements of arr are in the range [-1000, 1000].
 *     3. 0 <= k <= arr_len
 */
int64_t *maximum(const int64_t *arr, size_t arr_len, size_t k, size_t *out_len)
{
    *out_len = 0;
    if (k == 0) {
        return NULL;
    }

    int64_t *result = malloc(arr_len * sizeof *result);
    if (result == NULL) {
        return NULL;
    }
    memcpy(result, arr, arr_len * sizeof *result);
    qsort(result, arr_len, sizeof *result, compare_int64);

    /* The k largest values are at the end: move them to the front. */
    memmove(result, result + (arr_len - k), k * sizeof *result);
    *out_len = k;
    return result;
}
