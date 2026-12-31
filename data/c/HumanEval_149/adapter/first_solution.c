#include <stddef.h>
#include <stdlib.h>
#include <string.h>

/* Number of code points in a UTF-8 string. */
static size_t utf8_length(const char *s)
{
    size_t count = 0;
    for (; *s != '\0'; s++) {
        if (((unsigned char)*s & 0xC0) != 0x80) {
            count++;
        }
    }
    return count;
}

/* Orders strings by length, then alphabetically. */
static int compare_words(const void *a, const void *b)
{
    const char *x = *(const char *const *)a;
    const char *y = *(const char *const *)b;
    size_t len_x = utf8_length(x);
    size_t len_y = utf8_length(y);
    if (len_x != len_y) {
        return len_x < len_y ? -1 : 1;
    }
    return strcmp(x, y);
}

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
    *out_len = 0;
    const char **result = malloc((n > 0 ? n : 1) * sizeof *result);
    if (result == NULL) {
        return NULL;
    }

    size_t count = 0;
    for (size_t i = 0; i < n; i++) {
        if (utf8_length(lst[i]) % 2 == 0) {
            result[count++] = lst[i];
        }
    }

    qsort(result, count, sizeof *result, compare_words);
    *out_len = count;
    return result;
}
