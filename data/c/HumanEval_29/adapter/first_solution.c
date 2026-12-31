#include <stddef.h>
#include <stdlib.h>
#include <string.h>

/*
 * Filter an array of strings, keeping only the ones that start with a given
 * prefix. The kept strings stay in their original order, and duplicates are
 * preserved.
 *
 * All strings are NUL-terminated, valid UTF-8 and may hold non-ASCII text.
 * A character is a Unicode code point, not a byte: a string starts with the
 * prefix when its first code points are exactly those of the prefix. No
 * Unicode normalization is applied. Every string starts with the empty prefix.
 *
 * strings:      array of `count` strings (not modified)
 * count:        number of strings, may be 0
 * prefix:       the prefix to look for
 * result_count: out parameter, receives the number of strings in the result
 *
 * Returns an array of *result_count pointers, allocated with malloc. The caller
 * releases the array with free(). The pointers in it are the ones from
 * `strings`: the strings are not copied and must not be freed through the
 * result. When no string matches, *result_count is set to 0 and the returned
 * pointer may be NULL.
 *
 * Examples:
 *   filter_by_prefix(NULL, 0, "a", &n)
 *     -> {}, n == 0
 *   filter_by_prefix((const char *[]){"abc", "bcd", "cde", "array"}, 4, "a", &n)
 *     -> {"abc", "array"}, n == 2
 */
const char **filter_by_prefix(const char *const *strings, size_t count,
                              const char *prefix, size_t *result_count)
{
    *result_count = 0;
    if (count == 0) {
        return NULL;
    }

    const char **result = malloc(count * sizeof *result);
    if (result == NULL) {
        return NULL;
    }

    /* In valid UTF-8, a byte prefix is also a code point prefix. */
    size_t prefix_len = strlen(prefix);
    size_t kept = 0;
    for (size_t i = 0; i < count; i++) {
        if (strncmp(strings[i], prefix, prefix_len) == 0) {
            result[kept++] = strings[i];
        }
    }

    *result_count = kept;
    return result;
}
