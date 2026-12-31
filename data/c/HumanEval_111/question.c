#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/* A letter and the number of times it occurs. */
typedef struct {
    char letter[5]; /* one character: its UTF-8 bytes, NUL-terminated */
    int64_t count;
} letter_count;

/*
 * Given a string of letters separated by spaces, return the letter with the
 * most repetitions, together with its count. If several letters have the same
 * highest count, return all of them.
 *
 * `test` is a NUL-terminated UTF-8 string. A letter is one character, that is
 * one Unicode code point (not one byte), and it may be non-ASCII. Only the
 * space character ' ' is a separator.
 *
 * The result is an array allocated with malloc, with one entry per distinct
 * letter, in any order. Its number of entries is stored in *out_len. The caller
 * frees the array with free(). When there are no letters, *out_len is 0 and the
 * result may be NULL.
 *
 * Examples:
 *   histogram("a b c", &len)     returns {{"a", 1}, {"b", 1}, {"c", 1}}, len = 3
 *   histogram("a b b a", &len)   returns {{"a", 2}, {"b", 2}}, len = 2
 *   histogram("a b c a b", &len) returns {{"a", 2}, {"b", 2}}, len = 2
 *   histogram("b b b b a", &len) returns {{"b", 4}}, len = 1
 *   histogram("", &len)          returns an empty result, len = 0
 */
letter_count *histogram(const char *test, size_t *out_len)
{
    (void)test;
    *out_len = 0;
    return NULL;
}
