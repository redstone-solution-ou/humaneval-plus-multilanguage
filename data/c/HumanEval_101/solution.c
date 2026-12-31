#include <stddef.h>
#include <stdlib.h>
#include <string.h>

static const char SEPARATORS[] = ", \t\n\v\f\r";

/*
 * You will be given a string of words separated by commas or spaces. Your task
 * is to split the string into words and return an array of the words.
 *
 * s is a NUL-terminated UTF-8 string. Any run of commas and ASCII whitespace
 * (space, \t, \n, \v, \f, \r) separates two words, so no word is ever empty.
 *
 * The number of words is stored in *count. The returned array and each of its
 * words (NUL-terminated strings) are allocated separately with malloc; the
 * caller frees each word, then the array. If there are no words, *count is set
 * to 0 and the result may be NULL.
 *
 * For example:
 *   words_string("Hi, my name is John", &count)
 *     returns {"Hi", "my", "name", "is", "John"} and sets count to 5
 *   words_string("One, two, three, four, five, six", &count)
 *     returns {"One", "two", "three", "four", "five", "six"} and sets count to 6
 */
char **words_string(const char *s, size_t *count)
{
    *count = 0;

    size_t n = 0;
    const char *p = s + strspn(s, SEPARATORS);
    while (*p != '\0') {
        n++;
        p += strcspn(p, SEPARATORS);
        p += strspn(p, SEPARATORS);
    }
    if (n == 0) {
        return NULL;
    }

    char **words = malloc(n * sizeof *words);
    if (words == NULL) {
        abort();
    }

    p = s + strspn(s, SEPARATORS);
    for (size_t i = 0; i < n; i++) {
        size_t len = strcspn(p, SEPARATORS);
        words[i] = malloc(len + 1);
        if (words[i] == NULL) {
            abort();
        }
        memcpy(words[i], p, len);
        words[i][len] = '\0';
        p += len;
        p += strspn(p, SEPARATORS);
    }

    *count = n;
    return words;
}
