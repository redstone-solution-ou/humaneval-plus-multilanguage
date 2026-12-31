#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/**
 * Given an array representing a branch of a tree that has non-negative integer
 * nodes, your task is to pluck one of the nodes and return it.
 * The plucked node should be the node with the smallest even value.
 * If multiple nodes with the same smallest even value are found, return the
 * node that has the smallest index.
 *
 * The plucked node is returned as an array of two elements,
 * { smallest_value, its index }, and *out_size is set to 2.
 * If there are no even values or the given array is empty, return NULL and set
 * *out_size to 0.
 *
 * The result is allocated with malloc; the caller must free it.
 * The input array must not be modified. It may be NULL if arr_size is 0.
 *
 * Example 1:
 *     Input: arr = {4, 2, 3}, arr_size = 3
 *     Output: {2, 1}, *out_size = 2
 *     Explanation: 2 has the smallest even value, and 2 has the smallest index.
 *
 * Example 2:
 *     Input: arr = {1, 2, 3}, arr_size = 3
 *     Output: {2, 1}, *out_size = 2
 *     Explanation: 2 has the smallest even value, and 2 has the smallest index.
 *
 * Example 3:
 *     Input: arr = {}, arr_size = 0
 *     Output: NULL, *out_size = 0
 *
 * Example 4:
 *     Input: arr = {5, 0, 3, 0, 4, 2}, arr_size = 6
 *     Output: {0, 1}, *out_size = 2
 *     Explanation: 0 is the smallest value, but there are two zeros,
 *                  so we will choose the first zero, which has the smallest
 *                  index.
 *
 * Constraints:
 *     0 <= arr_size <= 10000
 *     0 <= arr[i]
 */
int64_t *pluck(const int64_t *arr, size_t arr_size, size_t *out_size)
{
    size_t best = arr_size; /* arr_size means "none found" */

    for (size_t i = 0; i < arr_size; i++) {
        if (arr[i] % 2 == 0 && (best == arr_size || arr[i] < arr[best])) {
            best = i;
        }
    }

    *out_size = 0;
    if (best == arr_size) {
        return NULL;
    }

    int64_t *result = malloc(2 * sizeof *result);
    if (result == NULL) {
        abort();
    }
    result[0] = arr[best];
    result[1] = (int64_t)best;
    *out_size = 2;
    return result;
}
