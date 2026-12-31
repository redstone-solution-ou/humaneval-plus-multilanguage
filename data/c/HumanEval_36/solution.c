#include <stdint.h>

/*
 * Return the number of times the digit 7 appears in the non-negative integers
 * less than n which are divisible by 11 or 13.
 *
 * Examples:
 *   fizz_buzz(50) => 0
 *   fizz_buzz(78) => 2
 *   fizz_buzz(79) => 3
 */
int64_t fizz_buzz(int64_t n);

static int64_t count_sevens(int64_t value)
{
    int64_t count = 0;
    while (value > 0) {
        if (value % 10 == 7) {
            count++;
        }
        value /= 10;
    }
    return count;
}

int64_t fizz_buzz(int64_t n)
{
    int64_t total = 0;
    for (int64_t i = 0; i < n; i++) {
        if (i % 11 == 0 || i % 13 == 0) {
            total += count_sevens(i);
        }
    }
    return total;
}
