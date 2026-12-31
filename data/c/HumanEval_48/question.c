#include <stdbool.h>
#include <string.h>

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
    (void)text;
    return false;
}
