#include <stddef.h>
#include <stdlib.h>
#include <string.h>

/*
 * Takes the array lst of n strings, drops the strings that have an odd length,
 * and returns the remaining strings in sorted order.
 *
 * The order is ascending by the length of each string. Strings of the same
 * length are sorted alphabetically (by byte value, as strcmp does).
 * The array may contain duplicates, and they are all kept.
 *
 * The strings are NUL-terminated UTF-8. The length of a string is its number
 * of characters (code points), which for ASCII text is its number of bytes.
 *
 * The result is an array allocated with malloc, and its number of items is
 * stored in *out_len (0 if no string remains). The caller frees the array.
 * Its items are the pointers from lst, not copies, so the caller must not
 * free them through the result. lst itself is not modified.
 *
 * Examples:
 *   sorted_list_sum((const char *[]){"aa", "a", "aaa"}, 3, &len)
 *     => {"aa"}, len = 1
 *   sorted_list_sum((const char *[]){"ab", "a", "aaa", "cd"}, 4, &len)
 *     => {"ab", "cd"}, len = 2
 */
const char **sorted_list_sum(const char *const *lst, size_t n, size_t *out_len)
{
    (void)lst;
    (void)n;
    *out_len = 0;
    return NULL;
}
