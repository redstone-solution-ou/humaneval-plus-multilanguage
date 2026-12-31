#include <stddef.h>
#include <stdlib.h>
#include <string.h>

/* True if the byte continues a UTF-8 sequence (it does not start a character). */
static int is_continuation(char byte)
{
    return ((unsigned char)byte & 0xC0) == 0x80;
}

/*
 * Return all the non-empty prefixes of the input string, from shortest to
 * longest.
 *
 * The string is NUL-terminated, valid UTF-8. A character is a Unicode code
 * point, not a byte: each prefix ends on a code point boundary, and there is
 * one prefix for each code point of the string.
 *
 * The number of prefixes is stored in *count. The result is an array of
 * *count NUL-terminated strings. The array and each of its strings are
 * allocated with malloc, and the caller frees each string, then the array.
 * For an empty string, *count is 0 and the result may be NULL.
 *
 * Examples:
 *   all_prefixes("abc", &count) returns {"a", "ab", "abc"}, count is 3
 */
char **all_prefixes(const char *string, size_t *count)
{
    *count = 0;

    size_t total = 0;
    for (const char *p = string; *p != '\0'; p++) {
        if (!is_continuation(*p)) {
            total++;
        }
    }
    if (total == 0) {
        return NULL;
    }

    char **prefixes = malloc(total * sizeof *prefixes);
    if (prefixes == NULL) {
        abort();
    }

    size_t end = 0;
    for (size_t i = 0; i < total; i++) {
        /* Move past the next code point. */
        end++;
        while (is_continuation(string[end])) {
            end++;
        }
        prefixes[i] = malloc(end + 1);
        if (prefixes[i] == NULL) {
            abort();
        }
        memcpy(prefixes[i], string, end);
        prefixes[i][end] = '\0';
    }

    *count = total;
    return prefixes;
}
