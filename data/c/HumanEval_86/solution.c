#include <stdint.h>
#include <stdlib.h>
#include <string.h>

static int compare_chars(const void *a, const void *b)
{
    uint32_t x = *(const uint32_t *)a;
    uint32_t y = *(const uint32_t *)b;
    return (x > y) - (x < y);
}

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
    size_t len = strlen(s);
    char *result = malloc(len + 1);
    uint32_t *word = malloc((len + 1) * sizeof *word);
    if (result == NULL || word == NULL) {
        free(result);
        free(word);
        return NULL;
    }

    size_t i = 0;
    size_t out = 0;
    while (i < len) {
        if (s[i] == ' ') {
            result[out++] = s[i++];
            continue;
        }

        /* Pack the UTF-8 bytes of each character into one integer: the order
           of these integers is the order of the code points. */
        size_t n = 0;
        while (i < len && s[i] != ' ') {
            uint32_t ch = (unsigned char)s[i++];
            while (((unsigned char)s[i] & 0xC0) == 0x80) {
                ch = (ch << 8) | (unsigned char)s[i++];
            }
            word[n++] = ch;
        }

        qsort(word, n, sizeof *word, compare_chars);

        for (size_t k = 0; k < n; k++) {
            for (int shift = 24; shift >= 0; shift -= 8) {
                unsigned char byte = (unsigned char)((word[k] >> shift) & 0xFF);
                if (byte != 0) {
                    result[out++] = (char)byte;
                }
            }
        }
    }
    result[out] = '\0';

    free(word);
    return result;
}
