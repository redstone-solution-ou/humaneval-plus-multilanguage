#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * The input is a string that holds multiple groups of nested parentheses,
 * separated by spaces. For each group, output the deepest level of nesting
 * of its parentheses.
 * E.g. (()()) has a maximum of two levels of nesting while ((())) has three.
 *
 * Returns an array allocated with malloc that holds one level per group, in
 * order, and stores its length in *out_len. The caller frees the array.
 * If there are no groups, *out_len is 0 and the result may be NULL.
 *
 * Example:
 *   size_t len;
 *   parse_nested_parens("(()()) ((())) () ((())()())", &len)
 *     returns {2, 3, 1, 3} and sets len to 4
 */
int64_t *parse_nested_parens(const char *paren_string, size_t *out_len)
{
    *out_len = 0;

    size_t groups = 0;
    for (const char *p = paren_string; *p != '\0'; p++) {
        if (*p != ' ' && (p == paren_string || p[-1] == ' ')) {
            groups++;
        }
    }
    if (groups == 0) {
        return NULL;
    }

    int64_t *levels = malloc(groups * sizeof *levels);
    if (levels == NULL) {
        return NULL;
    }

    size_t n = 0;
    const char *p = paren_string;
    while (*p != '\0') {
        if (*p == ' ') {
            p++;
            continue;
        }
        int64_t depth = 0;
        int64_t max_depth = 0;
        for (; *p != '\0' && *p != ' '; p++) {
            if (*p == '(') {
                depth++;
                if (depth > max_depth) {
                    max_depth = depth;
                }
            } else if (*p == ')') {
                depth--;
            }
        }
        levels[n++] = max_depth;
    }

    *out_len = n;
    return levels;
}
