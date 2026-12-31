#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

/**
 * Checks whether two elements at different positions of an array sum to zero.
 *
 * numbers: the array of integers; it is not modified.
 * count: the number of elements in the array; it may be 0.
 *
 * Returns true if there are two distinct elements (elements at two different
 * indices) in the array that sum to zero, and false otherwise.
 *
 * Examples:
 *   pairs_sum_to_zero((int64_t[]){1, 3, 5, 0}, 4)         => false
 *   pairs_sum_to_zero((int64_t[]){1, 3, -2, 1}, 4)        => false
 *   pairs_sum_to_zero((int64_t[]){1, 2, 3, 7}, 4)         => false
 *   pairs_sum_to_zero((int64_t[]){2, 4, -5, 3, 5, 7}, 6)  => true
 *   pairs_sum_to_zero((int64_t[]){1}, 1)                  => false
 */
bool pairs_sum_to_zero(const int64_t *numbers, size_t count)
{
    for (size_t i = 0; i < count; i++) {
        /* INT64_MIN has no opposite in int64_t, and its negation overflows. */
        if (numbers[i] == INT64_MIN) {
            continue;
        }
        int64_t opposite = -numbers[i];
        for (size_t j = i + 1; j < count; j++) {
            if (numbers[j] == opposite) {
                return true;
            }
        }
    }
    return false;
}
