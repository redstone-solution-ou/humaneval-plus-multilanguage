#include <stddef.h>
#include <stdlib.h>
#include <string.h>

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
    (void)string;
    *count = 0;
    return NULL;
}
