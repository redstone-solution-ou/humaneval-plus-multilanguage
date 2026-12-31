#include <stdbool.h>
#include <stdint.h>

static bool is_prime(int64_t n)
{
    if (n < 2) {
        return false;
    }
    if (n % 2 == 0) {
        return n == 2;
    }
    for (int64_t d = 3; d <= n / d; d += 2) {
        if (n % d == 0) {
            return false;
        }
    }
    return true;
}

/*
 * Returns the value of x if n is a prime number, and the value of y
 * otherwise.
 *
 * Any n less than 2 (including negative values) is not prime.
 *
 * Examples:
 *   x_or_y(7, 34, 12) == 34
 *   x_or_y(15, 8, 5) == 5
 */
int64_t x_or_y(int64_t n, int64_t x, int64_t y)
{
    return is_prime(n) ? x : y;
}
