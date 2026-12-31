#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/**
 * Circularly shift the decimal digits of the integer x to the right by shift
 * places, and return the result as a string.
 *
 * If shift is greater than the number of digits, return the digits reversed.
 * Zeros that move to the front are kept.
 *
 * Both x and shift are non-negative.
 *
 * The result is a null-terminated string allocated with malloc; the caller
 * must free it.
 *
 * Examples:
 *   circular_shift(12, 1) returns "21"
 *   circular_shift(12, 2) returns "12"
 */
char *circular_shift(int64_t x, int64_t shift)
{
    (void)x;
    (void)shift;
    return NULL;
}
