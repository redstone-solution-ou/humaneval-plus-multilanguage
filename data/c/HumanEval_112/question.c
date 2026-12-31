#include <stdbool.h>
#include <stddef.h>
#include <stdlib.h>
#include <string.h>

/* The result of reverse_delete. */
struct reverse_delete_result {
    char *text;         /* the remaining characters, NUL-terminated */
    bool is_palindrome; /* true if text is a palindrome */
};

/*
 * Delete from the string s all the characters that are equal to any character
 * in the string c, then check if the resulting string is a palindrome.
 *
 * A string is called a palindrome if it reads the same backward as forward.
 * The empty string is a palindrome.
 *
 * s and c are valid, NUL-terminated UTF-8 strings, and must not be modified.
 * A character is a whole Unicode code point, not a single byte.
 *
 * Return a structure that holds the resulting string and the result of the
 * check. The text member is allocated with malloc (also when it is empty), and
 * the caller must free it.
 *
 * Examples:
 *   reverse_delete("abcde", "ae")     => { "bcd", false }
 *   reverse_delete("abcdef", "b")     => { "acdef", false }
 *   reverse_delete("abcdedcba", "ab") => { "cdedc", true }
 */
struct reverse_delete_result reverse_delete(const char *s, const char *c)
{
    (void)s;
    (void)c;
    return (struct reverse_delete_result){ NULL, false };
}
