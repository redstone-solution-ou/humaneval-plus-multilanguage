#include <stdbool.h>
#include <stddef.h>
#include <string.h>

/* Number of bytes of the UTF-8 character that starts at s (*s is not NUL). */
static size_t char_length(const char *s)
{
    size_t n = 1;
    while (((unsigned char)s[n] & 0xC0) == 0x80) {
        n++;
    }
    return n;
}

/* Number of distinct characters in the UTF-8 string s. */
static size_t count_unique(const char *s)
{
    size_t unique = 0;
    size_t len;

    for (const char *p = s; *p != '\0'; p += len) {
        bool seen = false;
        len = char_length(p);
        for (const char *q = s; q < p && !seen; q += char_length(q)) {
            seen = char_length(q) == len && memcmp(q, p, len) == 0;
        }
        if (!seen) {
            unique++;
        }
    }
    return unique;
}

/**
 * Find the word with the maximum number of unique characters.
 *
 * If several words have the maximum number of unique characters, return the
 * one that comes first in lexicographical order (the order of strcmp).
 *
 * The words are NUL-terminated UTF-8 strings, and a character is a Unicode
 * code point.
 *
 * @param words  the array of words; it is not modified
 * @param count  the number of words in the array
 * @return a pointer to the chosen word, which is one of the elements of
 *         words, or NULL if count is 0. Nothing is allocated, so the caller
 *         must not free the result.
 *
 * Examples:
 *   find_max((const char *[]){"name", "of", "string"}, 3)   returns "string"
 *   find_max((const char *[]){"name", "enam", "game"}, 3)   returns "enam"
 *   find_max((const char *[]){"aaaaaaa", "bb", "cc"}, 3)    returns "aaaaaaa"
 */
const char *find_max(const char *const words[], size_t count)
{
    const char *best = NULL;
    size_t best_unique = 0;

    for (size_t i = 0; i < count; i++) {
        size_t unique = count_unique(words[i]);
        if (best == NULL || unique > best_unique ||
            (unique == best_unique && strcmp(words[i], best) < 0)) {
            best = words[i];
            best_unique = unique;
        }
    }
    return best;
}
