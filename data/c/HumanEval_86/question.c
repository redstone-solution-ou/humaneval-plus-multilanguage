#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/**
 * Return an ordered version of the string s.
 *
 * The ordered version of a string is a string where every word (words are
 * separated by the space character ' ') is replaced by a new word whose
 * characters are arranged in ascending order of their ASCII value.
 * Any other character, punctuation included, is part of a word.
 *
 * Note: keep the order of the words and the blank spaces of the sentence.
 *
 * s is a null-terminated UTF-8 string and must not be modified. A non-ASCII
 * character is kept whole and is ordered by its Unicode code point.
 *
 * The result is a new null-terminated string allocated with malloc; the
 * caller must free it.
 *
 * Examples:
 *   anti_shuffle("Hi") returns "Hi"
 *   anti_shuffle("hello") returns "ehllo"
 *   anti_shuffle("Hello World!!!") returns "Hello !!!Wdlor"
 */
char *anti_shuffle(const char *s)
{
    (void)s;
    /* TODO: implement */
    return NULL;
}
