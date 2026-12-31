#include <stddef.h>
#include <stdint.h>

/*
 * Return the number of elements of the array `nums` (of length `len`) that are
 * greater than 10 and whose first and last decimal digits are both odd
 * (1, 3, 5, 7, 9).
 *
 * `nums` is not modified. The result is 0 when `len` is 0.
 *
 * Examples:
 *   special_filter((int64_t[]){15, -73, 14, -15}, 4) => 1
 *   special_filter((int64_t[]){33, -2, -3, 45, 21, 109}, 6) => 2
 */
int64_t special_filter(const int64_t *nums, size_t len)
{
    int64_t count = 0;

    for (size_t i = 0; i < len; i++) {
        int64_t n = nums[i];
        if (n <= 10 || n % 2 == 0) {
            continue;
        }
        while (n >= 10) {
            n /= 10;
        }
        if (n % 2 != 0) {
            count++;
        }
    }
    return count;
}
