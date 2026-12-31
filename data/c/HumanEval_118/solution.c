#include <stdbool.h>
#include <stdlib.h>
#include <string.h>

static bool is_vowel(char c)
{
    return c != '\0' && strchr("aeiouAEIOU", c) != NULL;
}

/*
 * You are given a word. Find the vowel closest to the right end of the word
 * that stands between two consonants (case sensitive: the vowel is returned
 * in the same case as it has in the word).
 *
 * Vowels at the beginning and at the end of the word do not count. Return an
 * empty string if no vowel meets the above condition.
 *
 * You may assume that the given string contains English letters only.
 *
 * The result is a null-terminated string allocated with malloc; the caller
 * must free it.
 *
 * Examples:
 *   get_closest_vowel("yogurt") returns "u"
 *   get_closest_vowel("FULL") returns "U"
 *   get_closest_vowel("quick") returns ""
 *   get_closest_vowel("ab") returns ""
 */
char *get_closest_vowel(const char *word)
{
    char *result = calloc(2, 1);
    if (result == NULL) {
        return NULL;
    }

    size_t len = strlen(word);
    if (len < 3) {
        return result;
    }

    for (size_t i = len - 2; i > 0; i--) {
        if (is_vowel(word[i]) && !is_vowel(word[i - 1]) && !is_vowel(word[i + 1])) {
            result[0] = word[i];
            break;
        }
    }
    return result;
}
