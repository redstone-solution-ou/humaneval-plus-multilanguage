#include <stdlib.h>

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
    (void)sentence;
    return NULL;
}
