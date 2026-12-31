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
    (void)paren_string;
    *out_len = 0;
    return NULL;
}
