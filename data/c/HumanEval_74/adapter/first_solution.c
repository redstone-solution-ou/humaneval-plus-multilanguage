#include <stddef.h>

/* Total number of Unicode code points in the n UTF-8 strings of lst. */
static size_t total_chars(const char *const *lst, size_t n)
{
    size_t total = 0;
    for (size_t i = 0; i < n; i++) {
        for (const char *p = lst[i]; *p != '\0'; p++) {
            /* Count every byte that is not a UTF-8 continuation byte. */
            if (((unsigned char)*p & 0xC0u) != 0x80u) {
                total++;
            }
        }
    }
    return total;
}

/*
 * Given two arrays of strings, return the array whose strings have the smaller
 * total number of characters. If both arrays have the same total number of
 * characters, return the first one.
 *
 * lst1 holds len1 strings and lst2 holds len2 strings. Either length may be 0.
 * The strings are NUL-terminated, valid UTF-8. A character is a Unicode code
 * point, not a byte: "é" counts as 1 character although it takes 2 bytes.
 *
 * The function returns lst1 or lst2 itself, and stores the number of strings
 * of the returned array in *out_len. Nothing is copied or allocated: the
 * arrays and the strings still belong to the caller, who has no extra memory
 * to free.
 *
 * Examples (arrays shown as {...}, lengths omitted):
 *   total_match({}, {})                                 => {}
 *   total_match({"hi", "admin"}, {"hI", "Hi"})          => {"hI", "Hi"}
 *   total_match({"hi", "admin"}, {"hi", "hi", "admin", "project"})
 *                                                       => {"hi", "admin"}
 *   total_match({"hi", "admin"}, {"hI", "hi", "hi"})    => {"hI", "hi", "hi"}
 *   total_match({"4"}, {"1", "2", "3", "4", "5"})       => {"4"}
 */
const char *const *total_match(const char *const *lst1, size_t len1,
                               const char *const *lst2, size_t len2,
                               size_t *out_len)
{
    if (total_chars(lst1, len1) <= total_chars(lst2, len2)) {
        *out_len = len1;
        return lst1;
    }
    *out_len = len2;
    return lst2;
}
