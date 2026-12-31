#include <math.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Returns the integer closest to the number that the string `value` represents.
 * If the number is equidistant from two integers, rounds it away from zero.
 *
 * `value` is a null-terminated string that holds a decimal number. The number
 * is read as a double (as strtod does), and the result fits in an int64_t.
 *
 * Examples:
 *   closest_integer("10")   returns 10
 *   closest_integer("15.3") returns 15
 *
 * Note:
 * Rounding away from zero means that if the given number is equidistant from
 * two integers, the one you should return is the one that is the farthest from
 * zero. For example, closest_integer("14.5") should return 15 and
 * closest_integer("-14.5") should return -15.
 */
int64_t closest_integer(const char *value)
{
    /* llround rounds halfway cases away from zero. */
    return (int64_t)llround(strtod(value, NULL));
}
