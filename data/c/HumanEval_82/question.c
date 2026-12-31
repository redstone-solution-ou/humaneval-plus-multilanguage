#include <stdbool.h>
#include <stddef.h>

/*
 * Return true if the length of the string is a prime number, or false
 * otherwise.
 *
 * string is a null-terminated UTF-8 string. Its length is its number of
 * characters (Unicode code points), without the terminating null byte. For
 * ASCII text, this is the number of bytes.
 *
 * Examples:
 *   prime_length("Hello") == true
 *   prime_length("abcdcba") == true
 *   prime_length("kittens") == true
 *   prime_length("orange") == false
 */
bool prime_length(const char *string)
{
    (void)string;
    return false;
}
