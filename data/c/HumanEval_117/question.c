#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/**
 * Select the words of the string s that contain exactly n consonants, in the
 * order in which they appear in s.
 *
 * If the string s is empty, the result is empty.
 * You may assume that s contains only letters and spaces.
 *
 * @param s        NUL-terminated input string; it is not modified.
 * @param n        Number of consonants that a word must contain (n >= 0).
 * @param out_len  Receives the number of words in the result.
 * @return An array of *out_len NUL-terminated strings. The array and each of
 *         its strings are allocated separately with malloc, and the caller
 *         frees each string and then the array. When *out_len is 0, the
 *         result is either NULL or a pointer that can be passed to free.
 *
 * Examples:
 *   select_words("Mary had a little lamb", 4, &len) => {"little"}, len = 1
 *   select_words("Mary had a little lamb", 3, &len) => {"Mary", "lamb"}, len = 2
 *   select_words("simple white space", 2, &len)     => {}, len = 0
 *   select_words("Hello world", 4, &len)            => {"world"}, len = 1
 *   select_words("Uncle sam", 3, &len)              => {"Uncle"}, len = 1
 */
char **select_words(const char *s, int64_t n, size_t *out_len)
{
    (void)s;
    (void)n;
    (void)out_len;
    abort();
}
