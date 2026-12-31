#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

/* Number of decimal digits of a non-negative integer. */
static size_t count_digits(int64_t value)
{
    size_t digits = 1;
    while (value >= 10) {
        value /= 10;
        digits++;
    }
    return digits;
}

/**
 * Return a string containing the space-delimited numbers from 0 up to n
 * inclusive.
 *
 * n is non-negative. The result is a null-terminated string allocated with
 * malloc; the caller must free it.
 *
 * Examples:
 *   string_sequence(0) returns "0"
 *   string_sequence(5) returns "0 1 2 3 4 5"
 */
char *string_sequence(int64_t n)
{
    /* Each number takes its digits plus one byte: a space or the final NUL. */
    size_t size = 1;
    for (int64_t i = 0; i <= n; i++) {
        size += count_digits(i) + 1;
    }

    char *result = malloc(size);
    if (result == NULL) {
        return NULL;
    }
    result[0] = '\0';

    size_t length = 0;
    for (int64_t i = 0; i <= n; i++) {
        length += (size_t)snprintf(result + length, size - length,
                                   i == 0 ? "%" PRId64 : " %" PRId64, i);
    }
    return result;
}
