#include <stdint.h>
#include <stdlib.h>

/*
 * Given a non-negative integer n, compute the sum of its decimal digits and
 * return that sum written in binary.
 *
 * Examples:
 *   solve(1000) returns "1"     (the sum of the digits is 1)
 *   solve(150)  returns "110"   (the sum of the digits is 6)
 *   solve(147)  returns "1100"  (the sum of the digits is 12)
 *
 * Constraints: 0 <= n <= 10000.
 *
 * Returns a null-terminated string of the characters '0' and '1', without
 * a prefix and without leading zeros ("0" when the sum is 0). The string is
 * allocated with malloc, and the caller must free it.
 */
char *solve(int64_t n)
{
    unsigned int sum = 0;
    for (; n > 0; n /= 10) {
        sum += (unsigned int)(n % 10);
    }

    size_t len = 1;
    for (unsigned int rest = sum >> 1; rest > 0; rest >>= 1) {
        len++;
    }

    char *result = malloc(len + 1);
    if (result == NULL) {
        return NULL;
    }
    result[len] = '\0';
    for (size_t i = len; i > 0; i--) {
        result[i - 1] = (char)('0' + (sum & 1u));
        sum >>= 1;
    }
    return result;
}
