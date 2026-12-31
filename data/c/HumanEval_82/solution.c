#include <stdbool.h>
#include <stddef.h>

/* Count the code points of a UTF-8 string: skip the continuation bytes. */
static size_t utf8_length(const char *s)
{
    size_t n = 0;
    for (; *s != '\0'; s++) {
        if (((unsigned char)*s & 0xC0) != 0x80) {
            n++;
        }
    }
    return n;
}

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
    size_t n = utf8_length(string);
    if (n < 2) {
        return false;
    }
    for (size_t d = 2; d <= n / d; d++) {
        if (n % d == 0) {
            return false;
        }
    }
    return true;
}
