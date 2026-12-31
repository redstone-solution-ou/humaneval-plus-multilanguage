#include <stdint.h>

/*
 * Count the distinct characters of a string, regardless of case.
 *
 * `string` is a NUL-terminated, valid UTF-8 string. A character is a Unicode
 * code point, not a byte.
 *
 * Case is ignored for all of Unicode, not only for ASCII: the result is the
 * number of distinct code points in the lowercase form of the string, under
 * the full, locale-independent Unicode lowercase mapping. In particular:
 *   - U+0130 (capital I with dot above) becomes two code points, U+0069 U+0307;
 *   - U+03A3 (Greek capital sigma) becomes U+03C2 at the end of a word and
 *     U+03C3 elsewhere, and these two are distinct characters.
 * Characters without case (digits, spaces, punctuation, ...) count as they are.
 *
 * The function does not modify or free `string`.
 *
 * Examples:
 *   count_distinct_characters("xyzXYZ") returns 3
 *   count_distinct_characters("Jerry") returns 4
 */
int64_t count_distinct_characters(const char *string)
{
    (void)string;
    return 0;
}
