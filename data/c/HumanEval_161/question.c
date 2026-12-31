#include <stdlib.h>

/*
 * You are given a string s, as NUL-terminated, valid UTF-8.
 * If a character of s is a letter, reverse its case from lower to upper or
 * vice versa, otherwise keep it as it is.
 * If the string contains no letters, reverse the string.
 * The function should return the resulting string.
 *
 * A character is a Unicode code point, not a byte: the string is reversed by
 * code points, and the result is valid UTF-8 too.
 * A letter is any Unicode letter (general category L*), so non-ASCII letters
 * count. Letters without case (for example CJK ideographs) and titlecase
 * letters stay as they are, but they are still letters. Each letter is
 * converted on its own, with the full Unicode case mapping, which can give
 * more than one character (for example "ß" becomes "SS").
 *
 * The result is a NUL-terminated string allocated with malloc; the caller
 * frees it. The argument is not modified.
 *
 * Examples:
 *   solve("1234") returns "4321"
 *   solve("ab")   returns "AB"
 *   solve("#a@C") returns "#A@c"
 */
char *solve(const char *s)
{
    (void)s;
    return NULL;
}
