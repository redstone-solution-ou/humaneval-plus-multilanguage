#include <stddef.h>
#include <stdint.h>

/*
 * Given an array nums of nums_len integers, find the minimum sum of any
 * non-empty sub-array (contiguous run of elements) of nums.
 *
 * nums_len is at least 1, and the sums fit in an int64_t.
 *
 * Examples:
 *   min_subarray_sum((int64_t[]){2, 3, 4, 1, 2, 4}, 6) == 1
 *   min_subarray_sum((int64_t[]){-1, -2, -3}, 3) == -6
 */
int64_t min_subarray_sum(const int64_t *nums, size_t nums_len)
{
    int64_t current = nums[0];
    int64_t best = nums[0];

    for (size_t i = 1; i < nums_len; i++) {
        /* Extend the previous run only when it lowers the sum. */
        current = current < 0 ? current + nums[i] : nums[i];
        if (current < best) {
            best = current;
        }
    }
    return best;
}
