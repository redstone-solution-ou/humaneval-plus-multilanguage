#include <stdint.h>

/*
 * Return the length of the given string, in characters.
 *
 * `string` is a valid, NUL-terminated UTF-8 string. A character is a Unicode
 * code point, not a byte: a code point that is encoded on several bytes counts
 * as one character. The terminating NUL is not counted.
 *
 * Examples:
 *   string_length("")    returns 0
 *   string_length("abc") returns 3
 */
int64_t string_length(const char *string)
{
    (void)string;
    return -1; /* TODO: implement */
}
