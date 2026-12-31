#include <stdint.h>
#include <stdlib.h>

/*
 * Convert the non-negative number x to the given numerical base.
 *
 * Returns the representation of x in that base as a null-terminated string
 * of digits, most significant digit first, without leading zeros (the
 * representation of 0 is "0"). The base is at least 2 and less than 10.
 *
 * The string is allocated with malloc; the caller must free it.
 *
 * Examples:
 *   change_base(8, 3) returns "22"
 *   change_base(8, 2) returns "1000"
 *   change_base(7, 2) returns "111"
 */
char *change_base(int64_t x, int64_t base)
{
    size_t len = 1;
    for (int64_t rest = x / base; rest > 0; rest /= base) {
        len++;
    }

    char *result = malloc(len + 1);
    if (result == NULL) {
        return NULL;
    }

    result[len] = '\0';
    for (size_t i = len; i > 0; i--) {
        result[i - 1] = (char)('0' + x % base);
        x /= base;
    }
    return result;
}
