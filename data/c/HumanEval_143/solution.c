#include <stdbool.h>
#include <stddef.h>
#include <stdlib.h>
#include <string.h>

static bool is_prime(size_t n)
{
    if (n < 2) {
        return false;
    }
    for (size_t d = 2; d * d <= n; d++) {
        if (n % d == 0) {
            return false;
        }
    }
    return true;
}

/*
 * Return the words of a sentence whose lengths are prime numbers.
 *
 * sentence is a null-terminated string that contains some words separated by
 * a space. The result is a string that contains the words of the sentence
 * whose lengths are prime numbers, separated by a single space, in the same
 * order as in the original sentence. If there is no such word, the result is
 * the empty string.
 *
 * The result is a null-terminated string allocated with malloc. The caller
 * must free it. The sentence is not modified.
 *
 * Example 1:
 *     words_in_sentence("This is a test") returns "is"
 *
 * Example 2:
 *     words_in_sentence("lets go for swimming") returns "go for"
 *
 * Constraints:
 *     - 1 <= strlen(sentence) <= 100
 *     - sentence contains only letters and the spaces between the words
 */
char *words_in_sentence(const char *sentence)
{
    char *result = malloc(strlen(sentence) + 1);
    if (result == NULL) {
        return NULL;
    }

    size_t out = 0;
    const char *p = sentence;
    while (*p != '\0') {
        p += strspn(p, " ");
        size_t len = strcspn(p, " ");
        if (is_prime(len)) {
            if (out > 0) {
                result[out++] = ' ';
            }
            memcpy(result + out, p, len);
            out += len;
        }
        p += len;
    }
    result[out] = '\0';
    return result;
}
