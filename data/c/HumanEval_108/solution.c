#include <stddef.h>
#include <stdint.h>

/* Sum of the decimal digits of x; the leading digit carries the sign. */
static int signed_digit_sum(int64_t x)
{
    int sum = 0;

    /* The remainder has the sign of x, so INT64_MIN is never negated. */
    while (x >= 10 || x <= -10) {
        int digit = (int)(x % 10);
        sum += digit < 0 ? -digit : digit;
        x /= 10;
    }
    return sum + (int)x;
}

/*
 * Return how many of the n integers in arr have a sum of digits > 0.
 *
 * If a number is negative, its first signed digit is negative:
 * e.g. -123 has the signed digits -1, 2 and 3.
 *
 * Any int64_t value may appear in arr, including INT64_MIN.
 * When n is 0, arr is not read and the result is 0.
 *
 * Examples:
 *   count_nums(NULL, 0)                        == 0
 *   count_nums((int64_t[]){-1, 11, -11}, 3)    == 1
 *   count_nums((int64_t[]){1, 1, 2}, 3)        == 3
 */
size_t count_nums(const int64_t *arr, size_t n)
{
    size_t count = 0;

    for (size_t i = 0; i < n; i++) {
        if (signed_digit_sum(arr[i]) > 0) {
            count++;
        }
    }
    return count;
}
