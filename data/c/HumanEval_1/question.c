#include <stddef.h>
#include <stdlib.h>
#include <string.h>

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
    (void)paren_string;
    (void)out_count;
    abort();
}
