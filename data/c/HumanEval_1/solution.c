#include <stddef.h>
#include <stdlib.h>
#include <string.h>

static void *checked_malloc(size_t size)
{
    void *p = malloc(size);
    if (p == NULL) {
        abort();
    }
    return p;
}

/*
 * The input is a string containing multiple groups of nested parentheses.
 * Separate those groups into separate strings and return an array of them,
 * in the order in which they appear.
 *
 * Separate groups are balanced (each open brace is properly closed) and not
 * nested within each other. Ignore any spaces in the input string.
 *
 * paren_string: a null-terminated string.
 * out_count:    receives the number of groups in the returned array.
 *
 * Returns an array of *out_count null-terminated strings. The array and each
 * string are allocated with malloc; the caller frees each string and then the
 * array. When there are no groups, *out_count is 0 and the result may be NULL.
 *
 * Example:
 *   size_t n;
 *   separate_paren_groups("( ) (( )) (( )( ))", &n)
 *     returns {"()", "(())", "(()())"} and sets n to 3
 */
char **separate_paren_groups(const char *paren_string, size_t *out_count)
{
    size_t len = strlen(paren_string);
    /* Each group has at least two characters. */
    char **groups = checked_malloc((len / 2 + 1) * sizeof *groups);
    char *current = checked_malloc(len + 1);
    size_t count = 0;
    size_t current_len = 0;
    size_t depth = 0;

    for (size_t i = 0; i < len; i++) {
        char ch = paren_string[i];
        if (ch == '(') {
            depth++;
            current[current_len++] = ch;
        } else if (ch == ')' && depth > 0) {
            depth--;
            current[current_len++] = ch;
            if (depth == 0) {
                char *group = checked_malloc(current_len + 1);
                memcpy(group, current, current_len);
                group[current_len] = '\0';
                groups[count++] = group;
                current_len = 0;
            }
        }
    }

    free(current);
    *out_count = count;
    return groups;
}
