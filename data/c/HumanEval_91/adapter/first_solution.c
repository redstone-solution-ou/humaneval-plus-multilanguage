#include <stdint.h>
#include <string.h>

/*
 * You'll be given a string of words, and your task is to count the number
 * of boredoms. A boredom is a sentence that starts with the word "I".
 * Sentences are delimited by '.', '?' or '!'.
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
        /* s is at the start of a sentence. */
        if (s[0] == 'I' && s[1] == ' ') {
            count++;
        }
        s += strcspn(s, ".?!");
        if (*s == '\0') {
            return count;
        }
        s++;
        s += strspn(s, " \t\n\v\f\r");
    }
}
