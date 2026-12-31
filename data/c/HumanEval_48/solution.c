#include <stdbool.h>
#include <string.h>

/* Returns true if c is a continuation byte of a UTF-8 sequence. */
static bool is_continuation(char c)
{
    return ((unsigned char)c & 0xC0) == 0x80;
}

/*
 * Checks if the given string is a palindrome, that is, if it reads the same
 * forwards and backwards.
 *
 * text is a valid, NUL-terminated UTF-8 string. The comparison is made on
 * whole characters (code points), not on single bytes. For ASCII text, each
 * character is one byte.
 *
 * Examples:
 *   is_palindrome("")      => true
 *   is_palindrome("aba")   => true
 *   is_palindrome("aaaaa") => true
 *   is_palindrome("zbcd")  => false
 */
bool is_palindrome(const char *text)
{
    const char *left = text;
    const char *right = text + strlen(text); /* one past the last character */

    while (left < right) {
        size_t left_len = 1;
        while (is_continuation(left[left_len])) {
            left_len++;
        }

        const char *last = right - 1;
        while (last > left && is_continuation(*last)) {
            last--;
        }
        if (last == left) {
            return true; /* only the middle character remains */
        }

        size_t right_len = (size_t)(right - last);
        if (left_len != right_len || memcmp(left, last, left_len) != 0) {
            return false;
        }

        left += left_len;
        right = last;
    }
    return true;
}
