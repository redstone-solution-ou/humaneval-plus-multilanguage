#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Return a new array with the n elements of l, each incremented by 1.
 *
 * The input array l is not modified. The result is allocated with malloc and
 * its length is stored in *out_len. The caller must free the result.
 * When n is 0, *out_len is set to 0.
 *
 * Examples:
 *   size_t len;
 *   incr_list((int64_t[]){1, 2, 3}, 3, &len)
 *     returns {2, 3, 4}, with len == 3
 *   incr_list((int64_t[]){5, 3, 5, 2, 3, 3, 9, 0, 123}, 9, &len)
 *     returns {6, 4, 6, 3, 4, 4, 10, 1, 124}, with len == 9
 */
int64_t *incr_list(const int64_t *l, size_t n, size_t *out_len)
{
    *out_len = 0;
    int64_t *result = malloc((n > 0 ? n : 1) * sizeof *result);
    if (result == NULL) {
        return NULL;
    }
    for (size_t i = 0; i < n; i++) {
        result[i] = l[i] + 1;
    }
    *out_len = n;
    return result;
}
