#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

/* The result of largest_smallest_integers. */
typedef struct {
    bool has_negative;         /* true if the array has a negative integer */
    int64_t largest_negative;  /* meaningful only if has_negative is true */
    bool has_positive;         /* true if the array has a positive integer */
    int64_t smallest_positive; /* meaningful only if has_positive is true */
} extreme_integers_t;

/*
 * Find the largest of the negative integers and the smallest of the positive
 * integers in the array lst of len elements.
 *
 * If there are no negative integers, has_negative is false in the result.
 * If there are no positive integers, has_positive is false in the result.
 * The value that goes with a false flag is ignored.
 *
 * Examples:
 *   largest_smallest_integers((int64_t[]){2, 4, 1, 3, 5, 7}, 6)
 *     => has_negative = false, has_positive = true, smallest_positive = 1
 *   largest_smallest_integers(lst, 0)
 *     => has_negative = false, has_positive = false
 *   largest_smallest_integers((int64_t[]){0}, 1)
 *     => has_negative = false, has_positive = false
 */
extreme_integers_t largest_smallest_integers(const int64_t *lst, size_t len)
{
    extreme_integers_t result = {0};

    for (size_t i = 0; i < len; i++) {
        int64_t x = lst[i];
        if (x < 0) {
            if (!result.has_negative || x > result.largest_negative) {
                result.has_negative = true;
                result.largest_negative = x;
            }
        } else if (x > 0) {
            if (!result.has_positive || x < result.smallest_positive) {
                result.has_positive = true;
                result.smallest_positive = x;
            }
        }
    }
    return result;
}
