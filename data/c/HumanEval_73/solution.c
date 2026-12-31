#include <stddef.h>
#include <stdint.h>

/*
 * Given an array arr of n integers, return the minimum number of elements
 * that need to be changed to make the array palindromic. A palindromic array
 * is an array that reads the same backwards and forwards. In one change, you
 * can change one element to any other value.
 *
 * The array is not modified. n may be 0, in which case the result is 0.
 *
 * Examples:
 *   smallest_change((int64_t[]){1, 2, 3, 5, 4, 7, 9, 6}, 8) == 4
 *   smallest_change((int64_t[]){1, 2, 3, 4, 3, 2, 2}, 7) == 1
 *   smallest_change((int64_t[]){1, 2, 3, 2, 1}, 5) == 0
 */
int64_t smallest_change(const int64_t *arr, size_t n)
{
    int64_t changes = 0;

    for (size_t i = 0; i < n / 2; i++) {
        if (arr[i] != arr[n - 1 - i]) {
            changes++;
        }
    }
    return changes;
}
