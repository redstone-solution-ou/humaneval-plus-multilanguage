#include <stdlib.h>

/*
 * For a given string, flip lowercase characters to uppercase and uppercase
 * characters to lowercase.
 *
 * `string` is a valid, NUL-terminated UTF-8 string that may hold non-ASCII
 * text. A character is a Unicode code point, not a byte. The case mappings are
 * the full, locale-independent mappings of Unicode, whatever the current C
 * locale is:
 *   - a character can map to several characters, so the result can be longer
 *     than the input ("ß" becomes "SS");
 *   - a capital sigma "Σ" becomes "ς" at the end of a word, and "σ" elsewhere;
 *   - characters that are neither lowercase nor uppercase (digits, punctuation,
 *     titlecase letters, letters without case) are unchanged.
 *
 * Returns a new NUL-terminated UTF-8 string, allocated with malloc. The caller
 * frees it. The input is not modified.
 *
 * flip_case("Hello") returns "hELLO"
 */
char *flip_case(const char *string)
{
    (void)string;
    return NULL;
}
