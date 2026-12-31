#include <stdbool.h>
#include <stddef.h>
#include <stdlib.h>
#include <string.h>

/* Test if a byte is a continuation byte of a UTF-8 character. */
static inline bool is_continuation(char byte)
{
    return ((unsigned char)byte & 0xC0) == 0x80;
}

/* Test if the first `len` bytes of the UTF-8 string `s` are a palindrome,
 * character by character. */
bool is_palindrome(const char *s, size_t len)
{
    size_t lo = 0, hi = len;

    while (lo < hi) {
        size_t first = 1, last = 1;

        while (lo + first < hi && is_continuation(s[lo + first]))
            first++;
        while (last < hi - lo && is_continuation(s[hi - last]))
            last++;
        if (first != last || memcmp(s + lo, s + hi - last, first) != 0)
            return false;
        lo += first;
        hi -= last;
    }
    return true;
}

/**
 * Find the shortest palindrome that begins with a supplied string.
 *
 * Algorithm idea is simple:
 * - Find the longest postfix of the supplied string that is a palindrome.
 * - Append to the end of the string the reverse of the string prefix that
 *   comes before the palindromic suffix.
 *
 * `string` is a null-terminated UTF-8 string, and it is not modified. The
 * characters are reversed as whole UTF-8 characters, not as single bytes.
 *
 * Returns a new null-terminated string allocated with malloc. The caller
 * must free it.
 *
 * Examples:
 *   make_palindrome("")     returns ""
 *   make_palindrome("cat")  returns "catac"
 *   make_palindrome("cata") returns "catac"
 */
char *make_palindrome(const char *string)
{
    (void)string;
    /* TODO: implement */
    return NULL;
}
