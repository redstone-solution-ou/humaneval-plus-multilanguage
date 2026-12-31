#include <stdlib.h>
#include <string.h>

/*
 * Replace the spaces in a string.
 *
 * Every space in text is replaced with an underscore ('_'), except that a run
 * of more than 2 consecutive spaces is replaced, as a whole, with a single
 * dash ('-').
 *
 * text is a NUL-terminated UTF-8 string and may hold non-ASCII text. A
 * character is a Unicode code point, not a byte. Only the space character
 * U+0020 counts as a space; all other characters are copied unchanged.
 *
 * Returns a new NUL-terminated UTF-8 string allocated with malloc. The caller
 * must free it. The input string is not modified.
 *
 * Examples:
 *   fix_spaces("Example")        returns "Example"
 *   fix_spaces("Example 1")      returns "Example_1"
 *   fix_spaces(" Example 2")     returns "_Example_2"
 *   fix_spaces(" Example   3")   returns "_Example-3"
 */
char *fix_spaces(const char *text)
{
    /* The result is never longer than the input. */
    char *result = malloc(strlen(text) + 1);
    if (result == NULL) {
        return NULL;
    }

    char *out = result;
    while (*text != '\0') {
        if (*text != ' ') {
            *out++ = *text++;
            continue;
        }
        size_t run = strspn(text, " ");
        text += run;
        if (run > 2) {
            *out++ = '-';
        } else {
            while (run-- > 0) {
                *out++ = '_';
            }
        }
    }
    *out = '\0';
    return result;
}
