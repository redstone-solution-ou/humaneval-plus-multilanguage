#include <math.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/*
 * Returns the integer closest to the number that the string `value` represents.
 * If the number is equidistant from two integers, rounds it away from zero.
 *
 * `value` is a null-terminated string that holds a decimal number. The result
 * fits in an int64_t.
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
    const char *p = value;
    int negative = 0;
    uint64_t magnitude = 0;

    /* A number with an exponent (or inf, nan, hex) is read as a double. */
    if (strpbrk(value, "eEnNxX") != NULL) {
        return (int64_t)llround(strtod(value, NULL));
    }
    while (*p == ' ' || (*p >= '\t' && *p <= '\r')) {
        p++;
    }
    if (*p == '+' || *p == '-') {
        negative = *p == '-';
        p++;
    }
    /* The digits of the integer part are read exactly, with no double. */
    while (*p >= '0' && *p <= '9') {
        magnitude = magnitude * 10 + (uint64_t)(*p - '0');
        p++;
    }
    /* The first digit of the fraction decides: a half rounds away from zero. */
    if (*p == '.' && p[1] >= '5' && p[1] <= '9') {
        magnitude++;
    }
    return negative ? (int64_t)(0 - magnitude) : (int64_t)magnitude;
}
