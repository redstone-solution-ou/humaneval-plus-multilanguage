#include <stdint.h>
#include <string.h>

/*
 * You'll be given a string of words, and your task is to count the number
 * of boredoms. A boredom is a sentence that starts with the word "I".
 * Sentences are delimited by '.', '?' or '!'.
 *
 * Whitespace at the start and at the end of a sentence is ignored. A sentence
 * starts with the word "I" when, after that, it starts with "I " ('I', then
 * a space).
 *
 * s is a null-terminated string and is not modified.
 *
 * For example:
 *   is_bored("Hello world") returns 0
 *   is_bored("The sky is blue. The sun is shining. I love this weather") returns 1
 */
int64_t is_bored(const char *s)
{
    int64_t count = 0;

    for (;;) {
        /* s is at the start of a sentence: skip its leading whitespace. */
        s += strspn(s, " \t\n\v\f\r\x1c\x1d\x1e\x1f");
        if (s[0] == 'I' && s[1] == ' ') {
            count++;
        }
        s += strcspn(s, ".?!");
        if (*s == '\0') {
            return count;
        }
        s++;
    }
}
