#include <stddef.h>
#include <stdint.h>

/**
 * Given a non-empty array `lst` of `n` integers, return the sum of all of the
 * odd elements that are in even positions (positions are 0-based indices).
 *
 * Examples:
 *   solution((int64_t[]){5, 8, 7, 1}, 4)       => 12
 *   solution((int64_t[]){3, 3, 3, 3, 3}, 5)    => 9
 *   solution((int64_t[]){30, 13, 24, 321}, 4)  => 0
 */
int64_t solution(const int64_t *lst, size_t n)
{
    int64_t sum = 0;

    for (size_t i = 0; i < n; i += 2) {
        /* The remainder is -1 for negative odd values, so compare with 0. */
        if (lst[i] % 2 != 0) {
            sum += lst[i];
        }
    }
    return sum;
}
