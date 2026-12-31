#include <stdbool.h>
#include <stdint.h>

/*
 * Return true if the number x is a simple power of n, and false otherwise.
 *
 * x is a simple power of n if n raised to some non-negative integer exponent
 * equals x. Both x and n may be zero or negative.
 *
 * Examples:
 *   is_simple_power(1, 4) => true
 *   is_simple_power(2, 2) => true
 *   is_simple_power(8, 2) => true
 *   is_simple_power(3, 2) => false
 *   is_simple_power(3, 1) => false
 *   is_simple_power(5, 3) => false
 */
bool is_simple_power(int64_t x, int64_t n)
{
    if (x == 1) {
        return true; /* n to the power 0 */
    }
    if (n == 0 || n == -1) {
        return x == n;
    }
    if (n == 1 || x == 0) {
        return false;
    }

    /* Here |n| >= 2 and x != 0: divide, so that nothing can overflow. */
    while (x % n == 0) {
        x /= n;
    }
    return x == 1;
}
