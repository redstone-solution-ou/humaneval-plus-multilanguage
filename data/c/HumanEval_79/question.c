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
    (void)decimal;
    return NULL;
}
