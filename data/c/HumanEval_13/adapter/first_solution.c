#include <stdint.h>
#include <stdlib.h>

/*
 * Return the greatest common divisor of the two integers a and b.
 *
 * Examples:
 *   greatest_common_divisor(3, 5)   => 1
 *   greatest_common_divisor(25, 15) => 5
 */
int64_t greatest_common_divisor(int64_t a, int64_t b)
{
    while (b != 0) {
        int64_t r = a % b;
        a = b;
        b = r;
    }
    return a < 0 ? -a : a;
}
