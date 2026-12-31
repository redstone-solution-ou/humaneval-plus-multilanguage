#include <stdint.h>
#include <string.h>

/*
 * Takes a null-terminated string representing a word and returns the number
 * of vowels in the string. Vowels in this case are 'a', 'e', 'i', 'o', 'u'.
 * Here, 'y' is also a vowel, but only when it is at the end of the given word.
 *
 * Examples:
 *   vowels_count("abcde") returns 2
 *   vowels_count("ACEDY") returns 3
 */
int64_t vowels_count(const char *s)
{
    size_t len = strlen(s);
    int64_t count = 0;

    for (size_t i = 0; i < len; i++) {
        if (strchr("aeiouAEIOU", s[i]) != NULL) {
            count++;
        }
    }
    if (len > 0 && (s[len - 1] == 'y' || s[len - 1] == 'Y')) {
        count++;
    }
    return count;
}
