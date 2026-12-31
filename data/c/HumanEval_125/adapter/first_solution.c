#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/*
 * Result of split_words: either a list of words or a count.
 *
 * If is_count is true, only count is meaningful.
 * If is_count is false, words holds len NUL-terminated strings
 * (words may be NULL when len is 0).
 */
typedef struct {
    bool is_count;
    int64_t count;
    char **words;
    size_t len;
} split_result;

static void *xmalloc(size_t size)
{
    void *p = malloc(size);
    if (p == NULL) {
        abort();
    }
    return p;
}

/* Split txt on runs of the characters in seps, without empty words. */
static split_result split_on(const char *txt, const char *seps)
{
    split_result res = {0};

    for (const char *p = txt + strspn(txt, seps); *p != '\0';) {
        res.len++;
        p += strcspn(p, seps);
        p += strspn(p, seps);
    }
    if (res.len == 0) {
        return res;
    }

    res.words = xmalloc(res.len * sizeof *res.words);
    size_t i = 0;
    for (const char *p = txt + strspn(txt, seps); *p != '\0';) {
        size_t n = strcspn(p, seps);
        char *word = xmalloc(n + 1);
        memcpy(word, p, n);
        word[n] = '\0';
        res.words[i++] = word;
        p += n;
        p += strspn(p, seps);
    }
    return res;
}

/*
 * Given a string of words, return the list of words split on whitespace.
 * If the text contains no space, split on commas ',' instead. If it contains
 * no commas either, return the number of lower-case letters with odd order in
 * the alphabet, where 'a' has order 0, 'b' has order 1, ... 'z' has order 25.
 *
 * Details:
 *   - The space character ' ' decides whether the text is split on whitespace.
 *     The split then happens on runs of any whitespace (as for isspace), and
 *     commas stay in the words.
 *   - When splitting on commas, any other whitespace characters (such as '\n')
 *     also separate words.
 *   - Empty words are never part of the result.
 *
 * txt is a NUL-terminated string and is not modified. The words array and each
 * word are allocated separately with malloc; the caller frees every word, then
 * the array.
 *
 * Examples:
 *   split_words("Hello world!") => words {"Hello", "world!"}, len 2
 *   split_words("Hello,world!") => words {"Hello", "world!"}, len 2
 *   split_words("abcdef")       => is_count true, count 3
 */
split_result split_words(const char *txt)
{
    if (strchr(txt, ' ') != NULL) {
        return split_on(txt, " \t\n\v\f\r");
    }
    if (strchr(txt, ',') != NULL) {
        return split_on(txt, ", \t\n\v\f\r");
    }

    split_result res = {.is_count = true};
    for (const char *p = txt; *p != '\0'; p++) {
        if (*p >= 'a' && *p <= 'z' && (*p - 'a') % 2 == 1) {
            res.count++;
        }
    }
    return res;
}
