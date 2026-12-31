#include <stdbool.h>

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
    (void)s0;
    (void)s1;
    return false;
}
