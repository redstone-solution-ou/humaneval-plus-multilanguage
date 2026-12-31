#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>

/*
 * Given an array lst of n strings, where each string consists of only digits,
 * return an array of strings.
 *
 * Each element i of the output should be "the number of odd elements in the
 * string i of the input." where all the i's should be replaced by the number
 * of odd digits in the i'th string of the input.
 *
 * The length of the returned array is stored in *out_len. The array and each
 * of its strings are allocated with malloc, and the caller frees them. When
 * the result is empty, the function may return NULL.
 *
 * Examples:
 *   odd_count((const char *[]){"1234567"}, 1, &len)
 *     returns {"the number of odd elements 4n the str4ng 4 of the 4nput."}
 *     and sets len to 1
 *   odd_count((const char *[]){"3", "11111111"}, 2, &len)
 *     returns {"the number of odd elements 1n the str1ng 1 of the 1nput.",
 *              "the number of odd elements 8n the str8ng 8 of the 8nput."}
 *     and sets len to 2
 */
char **odd_count(const char *const *lst, size_t n, size_t *out_len)
{
    (void)lst;
    (void)n;
    *out_len = 0;
    return NULL;
}
