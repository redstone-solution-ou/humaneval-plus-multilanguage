#include <stddef.h>
#include <stdlib.h>
#include <string.h>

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
    (void)s;
    *count = 0;
    return NULL;
}
