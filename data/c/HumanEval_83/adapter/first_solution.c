#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/*
 * Given a positive integer n, return the count of the numbers of n-digit
 * positive integers that start or end with 1.
 *
 * The count can be far larger than any built-in integer type, so it is
 * returned as a NUL-terminated string of its decimal digits, with no sign,
 * no leading zeros and no separators.
 *
 * The string is allocated with malloc; the caller must free it.
 */
char *starts_one_ends(int64_t n)
{
    if (n < 1) {
        return NULL;
    }

    /* The count is 1 for n == 1, and 18 * 10^(n - 2) otherwise:
     * in both cases it has exactly n decimal digits. */
    size_t len = (size_t)n;
    char *digits = malloc(len + 1);
    if (digits == NULL) {
        return NULL;
    }
    memset(digits, '0', len);
    digits[0] = '1';
    if (len > 1) {
        digits[1] = '8';
    }
    digits[len] = '\0';
    return digits;
}
