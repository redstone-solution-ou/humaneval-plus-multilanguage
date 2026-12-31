#include <stdint.h>
#include <stdlib.h>

/*
 * Return the product of the unit digits of a and b.
 *
 * The unit digit of a negative number is the last digit of its absolute
 * value, so the result is never negative. The input is always valid.
 *
 * Examples:
 *   multiply(148, 412)   returns 16
 *   multiply(19, 28)     returns 72
 *   multiply(2020, 1851) returns 0
 *   multiply(14, -15)    returns 20
 */
int64_t multiply(int64_t a, int64_t b)
{
    /* Take the remainder first, so that INT64_MIN does not overflow. */
    return llabs(a % 10) * llabs(b % 10);
}
