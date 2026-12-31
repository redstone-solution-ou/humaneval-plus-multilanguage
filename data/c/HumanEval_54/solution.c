#include <stdbool.h>
#include <stddef.h>
#include <string.h>

/* Return true if every UTF-8 character of a also occurs in b. */
static bool chars_included(const char *a, const char *b)
{
    while (*a != '\0') {
        char ch[5] = {0};
        size_t n = 0;

        /* Copy the lead byte, then its continuation bytes. */
        do {
            ch[n] = a[n];
            n++;
        } while (n < 4 && ((unsigned char)a[n] & 0xC0) == 0x80);

        if (strstr(b, ch) == NULL) {
            return false;
        }
        a += n;
    }
    return true;
}

/*
 * Check if two words have the same characters.
 *
 * Return true if every character that occurs in s0 also occurs in s1, and
 * every character that occurs in s1 also occurs in s0. The number of
 * occurrences and the order do not matter.
 *
 * s0 and s1 are null-terminated, valid UTF-8 strings, possibly empty. A
 * character is a Unicode code point, which can take more than one byte.
 *
 * Examples:
 *   same_chars("eabcdzzzz", "dddzzzzzzzddeddabc") returns true
 *   same_chars("abcd", "dddddddabc")              returns true
 *   same_chars("dddddddabc", "abcd")              returns true
 *   same_chars("eabcd", "dddddddabc")             returns false
 *   same_chars("abcd", "dddddddabce")             returns false
 *   same_chars("eabcdzzzz", "dddzzzzzzzddddabc")  returns false
 */
bool same_chars(const char *s0, const char *s1)
{
    return chars_included(s0, s1) && chars_included(s1, s0);
}
