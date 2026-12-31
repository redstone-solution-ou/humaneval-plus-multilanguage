#include <stdint.h>

/*
 * Given a positive integer n, return the product of its odd decimal digits.
 * Return 0 if all digits are even.
 *
 * For example:
 *   digits(1)   == 1
 *   digits(4)   == 0
 *   digits(235) == 15
 */
int64_t digits(int64_t n)
{
    int64_t product = 1;
    int found_odd = 0;

    for (; n > 0; n /= 10) {
        int64_t digit = n % 10;
        if (digit % 2 != 0) {
            product *= digit;
            found_odd = 1;
        }
    }
    return found_odd ? product : 0;
}
