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

/*
 * Given a string of words, return the list of words split on whitespace.
 * If the text contains no whitespace, split on commas ',' instead. If it
 * contains no commas either, return the number of lower-case letters with odd
 * order in the alphabet, where 'a' has order 0, 'b' has order 1, ... 'z' has
 * order 25.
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
    (void)txt;
    /* TODO: implement */
    return (split_result){0};
}
