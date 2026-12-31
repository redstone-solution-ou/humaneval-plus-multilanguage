#include <stdlib.h>
#include <string.h>

/*
 * The inputs are two NUL-terminated strings a and b consisting only of the
 * characters '1' and '0'.
 * Perform binary XOR on these inputs, character by character from the start,
 * and return the result also as a string. If the lengths differ, the result
 * has the length of the shorter input.
 *
 * The result is a NUL-terminated string allocated with malloc; the caller
 * must free it. The inputs are not modified.
 *
 * Example:
 *   string_xor("010", "110") returns "100"
 */
char *string_xor(const char *a, const char *b)
{
    size_t len_a = strlen(a);
    size_t len_b = strlen(b);
    size_t n = len_a < len_b ? len_a : len_b;

    char *result = malloc(n + 1);
    if (result == NULL) {
        return NULL;
    }
    for (size_t i = 0; i < n; i++) {
        result[i] = a[i] == b[i] ? '0' : '1';
    }
    result[n] = '\0';
    return result;
}
