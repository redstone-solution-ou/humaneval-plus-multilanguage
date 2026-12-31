#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/*
 * Concatenate an array of strings into a single string.
 *
 * strings: an array of `count` NUL-terminated UTF-8 strings. The function
 *          neither modifies nor frees them. When `count` is 0, the array
 *          must not be read.
 * count:   the number of strings in the array.
 *
 * The strings can hold non-ASCII text. A character is a Unicode code point,
 * not a byte: it can take from 1 to 4 bytes in UTF-8. The result holds all
 * the characters of the strings, in order, as valid UTF-8.
 *
 * Returns a NUL-terminated UTF-8 string allocated with malloc (an empty
 * string when there is nothing to concatenate). The caller frees it with
 * free(). Returns NULL only if the allocation fails.
 *
 * Examples:
 *   concatenate(NULL, 0)                              returns ""
 *   concatenate((const char *[]){"a", "b", "c"}, 3)   returns "abc"
 */
char *concatenate(const char *const *strings, size_t count)
{
    size_t total = 0;
    for (size_t i = 0; i < count; i++) {
        total += strlen(strings[i]);
    }

    char *result = malloc(total + 1);
    if (result == NULL) {
        return NULL;
    }

    char *out = result;
    for (size_t i = 0; i < count; i++) {
        size_t length = strlen(strings[i]);
        memcpy(out, strings[i], length);
        out += length;
    }
    *out = '\0';
    return result;
}
