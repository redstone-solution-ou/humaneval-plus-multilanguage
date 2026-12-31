#include <stdbool.h>
#include <stddef.h>
#include <string.h>

/*
 * Return true if the word b, or any of its rotations, is a substring of the
 * word a, and false otherwise.
 *
 * Both words are NUL-terminated UTF-8 strings, and a rotation moves whole
 * characters. The empty word is a substring of every word.
 *
 * Examples:
 *   cycpattern_check("abcd", "abd")     => false
 *   cycpattern_check("hello", "ell")    => true
 *   cycpattern_check("whassup", "psus") => false
 *   cycpattern_check("abab", "baa")     => true
 *   cycpattern_check("efef", "eeff")    => false
 *   cycpattern_check("himenss", "simen") => true
 */
bool cycpattern_check(const char *a, const char *b)
{
    (void)a;
    (void)b;
    return false;
}
