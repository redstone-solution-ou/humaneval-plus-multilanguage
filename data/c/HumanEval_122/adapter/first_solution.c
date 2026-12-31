#include <stddef.h>
#include <stdint.h>

/*
 * Given a non-empty array arr of len integers and an integer k, return the
 * sum of the elements with at most two digits among the first k elements
 * of arr. The sign of a negative number does not count as a digit, so -42
 * has two digits.
 *
 * Example:
 *
 *   const int64_t arr[] = {111, 21, 3, 4000, 5, 6, 7, 8, 9};
 *   add_elements(arr, 9, 4) returns 24  (the sum of 21 + 3)
 *
 * Constraints:
 *   1. 1 <= len <= 100
 *   2. 1 <= k <= len
 */
int64_t add_elements(const int64_t *arr, size_t len, size_t k)
{
    int64_t sum = 0;

    for (size_t i = 0; i < k && i < len; i++) {
        if (arr[i] >= -99 && arr[i] <= 99) {
            sum += arr[i];
        }
    }
    return sum;
}
