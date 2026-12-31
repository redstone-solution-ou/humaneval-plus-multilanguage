#include <stddef.h>

/*
 * Return the longest of the `count` strings in `strings`. If several strings
 * share the greatest length, return the first of them. Return NULL if `count`
 * is 0.
 *
 * The strings are NUL-terminated, valid UTF-8. The length of a string is its
 * number of characters, where a character is a Unicode code point, not a byte
 * or a UTF-16 unit.
 *
 * The result is one of the pointers in `strings`, not a copy: the caller must
 * not free it separately from the input.
 *
 * Examples:
 *   longest(NULL, 0)                                   returns NULL
 *   longest((const char *[]){"a", "b", "c"}, 3)        returns "a"
 *   longest((const char *[]){"a", "bb", "ccc"}, 3)     returns "ccc"
 */
const char *longest(const char *const strings[], size_t count)
{
    (void)strings;
    (void)count;
    return NULL;
}
