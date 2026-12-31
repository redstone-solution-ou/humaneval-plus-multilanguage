#include <stddef.h>

/* Number of Unicode code points in a valid UTF-8 string. */
static size_t utf8_length(const char *s)
{
    size_t length = 0;
    for (; *s != '\0'; s++) {
        /* Count every byte that is not a continuation byte (10xxxxxx). */
        if (((unsigned char)*s & 0xC0) != 0x80) {
            length++;
        }
    }
    return length;
}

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
    const char *best = NULL;
    size_t best_length = 0;

    for (size_t i = 0; i < count; i++) {
        size_t length = utf8_length(strings[i]);
        if (best == NULL || length > best_length) {
            best = strings[i];
            best_length = length;
        }
    }
    return best;
}
