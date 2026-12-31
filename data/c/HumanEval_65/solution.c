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
    char digits[32];
    snprintf(digits, sizeof digits, "%" PRId64, x);
    size_t len = strlen(digits);

    char *result = malloc(len + 1);
    if (result == NULL) {
        return NULL;
    }

    if (shift > (int64_t)len) {
        for (size_t i = 0; i < len; i++) {
            result[i] = digits[len - 1 - i];
        }
    } else {
        size_t tail = (size_t)shift;
        size_t head = len - tail;
        memcpy(result, digits + head, tail);
        memcpy(result + tail, digits, head);
    }
    result[len] = '\0';
    return result;
}
