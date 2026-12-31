#include <stdbool.h>
#include <stddef.h>
#include <stdlib.h>
#include <string.h>

/* The result of reverse_delete. */
struct reverse_delete_result {
    char *text;         /* the remaining characters, NUL-terminated */
    bool is_palindrome; /* true if text is a palindrome */
};

static bool is_continuation(char byte)
{
    return ((unsigned char)byte & 0xC0) == 0x80;
}

/* Number of bytes of the UTF-8 character that starts at p (*p is not NUL). */
static size_t char_length(const char *p)
{
    size_t n = 1;
    while (is_continuation(p[n]))
        n++;
    return n;
}

/* Check if the string set contains the character of n bytes at p. */
static bool contains_char(const char *set, const char *p, size_t n)
{
    while (*set != '\0') {
        size_t m = char_length(set);
        if (m == n && memcmp(set, p, n) == 0)
            return true;
        set += m;
    }
    return false;
}

/* Check if the len bytes of UTF-8 at text are a palindrome of characters. */
static bool is_palindrome_text(const char *text, size_t len)
{
    size_t left = 0;
    size_t right = len; /* one past the last character to compare */

    while (left < right) {
        size_t n = char_length(text + left);
        size_t last = right - 1;
        while (last > left && is_continuation(text[last]))
            last--;
        if (last == left)
            return true;
        if (right - last != n || memcmp(text + left, text + last, n) != 0)
            return false;
        left += n;
        right = last;
    }
    return true;
}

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
    char *text = malloc(strlen(s) + 1);
    if (text == NULL)
        abort();

    size_t len = 0;
    while (*s != '\0') {
        size_t n = char_length(s);
        if (!contains_char(c, s, n)) {
            memcpy(text + len, s, n);
            len += n;
        }
        s += n;
    }
    text[len] = '\0';

    return (struct reverse_delete_result){ text, is_palindrome_text(text, len) };
}
