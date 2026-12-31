#include <stdbool.h>
#include <stdint.h>
#include <stdlib.h>

/**
 * Your task is to implement a function that will simplify the expression
 * x * n. The function returns true if x * n evaluates to a whole number and
 * false otherwise. Both x and n are null-terminated string representations of
 * a fraction, and have the following format, <numerator>/<denominator>, where
 * both numerator and denominator are positive whole numbers.
 *
 * You can assume that x and n are valid fractions, and do not have zero as
 * denominator. Each numerator and each denominator fits in an int64_t, but
 * their products may not.
 *
 * simplify("1/5", "5/1") returns true
 * simplify("1/6", "2/1") returns false
 * simplify("7/10", "10/2") returns false
 */
bool simplify(const char *x, const char *n)
{
    (void)x;
    (void)n;
    return false;
}
