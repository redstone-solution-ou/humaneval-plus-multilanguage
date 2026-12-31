#include <stdlib.h>

/**
 * Convert a non-negative number to binary format.
 *
 * The result is a string in which each character represents a binary digit,
 * '0' or '1'. There is an extra couple of characters "db" at the beginning
 * and at the end of the string. The extra characters are there to help with
 * the format.
 *
 * The number can be larger than 64 bits, so it is passed as an __int128
 * (a GCC extension).
 *
 * @param decimal  the number to convert, decimal >= 0
 * @return a null-terminated string allocated with malloc; the caller must
 *         free it
 *
 * Examples:
 *   decimal_to_binary(15)  returns "db1111db"
 *   decimal_to_binary(32)  returns "db100000db"
 */
char *decimal_to_binary(__int128 decimal)
{
    unsigned __int128 value = (unsigned __int128)decimal;

    /* Zero still takes one digit. */
    size_t digits = 1;
    for (unsigned __int128 rest = value >> 1; rest != 0; rest >>= 1) {
        digits++;
    }

    /* "db" + digits + "db" + terminator */
    char *result = malloc(digits + 5);
    if (result == NULL) {
        return NULL;
    }

    result[0] = 'd';
    result[1] = 'b';
    for (size_t i = digits; i > 0; i--) {
        result[1 + i] = (value & 1) ? '1' : '0';
        value >>= 1;
    }
    result[digits + 2] = 'd';
    result[digits + 3] = 'b';
    result[digits + 4] = '\0';
    return result;
}
