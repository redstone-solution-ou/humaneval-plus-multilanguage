#include <stddef.h>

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
    (void)words;
    (void)count;
    return NULL;
}
