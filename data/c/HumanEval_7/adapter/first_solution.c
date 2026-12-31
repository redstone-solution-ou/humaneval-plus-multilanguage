#include <stddef.h>
#include <stdlib.h>
#include <string.h>

/*
 * Filter an array of strings, keeping only the ones that contain the given
 * substring. The order of the strings is preserved.
 *
 * strings:   array of `count` NUL-terminated strings
 * count:     number of strings in the array (may be 0)
 * substring: NUL-terminated string to look for
 * out_count: receives the number of strings in the result
 *
 * Returns a newly allocated (malloc) array of *out_count pointers. The caller
 * must free the array, but not its elements: they point to the input strings.
 * When the result is empty, *out_count is 0 and the returned pointer may be
 * NULL.
 *
 * Examples:
 *   filter_by_substring(NULL, 0, "a", &n)
 *     => {}, n = 0
 *   filter_by_substring((const char *[]){"abc", "bacd", "cde", "array"}, 4, "a", &n)
 *     => {"abc", "bacd", "array"}, n = 3
 */
const char **filter_by_substring(const char *const *strings, size_t count, const char *substring, size_t *out_count)
{
    *out_count = 0;
    if (count == 0) {
        return NULL;
    }

    const char **result = malloc(count * sizeof *result);
    if (result == NULL) {
        return NULL;
    }

    size_t n = 0;
    for (size_t i = 0; i < count; i++) {
        if (strstr(strings[i], substring) != NULL) {
            result[n++] = strings[i];
        }
    }
    *out_count = n;
    return result;
}
