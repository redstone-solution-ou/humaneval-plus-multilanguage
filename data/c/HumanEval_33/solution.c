#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

static int compare_int64(const void *a, const void *b)
{
    int64_t x = *(const int64_t *)a;
    int64_t y = *(const int64_t *)b;
    return (x > y) - (x < y);
}

/*
 * Returns a new array l' with the same length as the array l of n elements,
 * such that l' is identical to l at the indices that are not divisible by
 * three, while its values at the indices that are divisible by three are the
 * values of l at those same indices, but sorted in ascending order.
 *
 * Indices start at 0. The input array is not modified.
 *
 * The result is allocated with malloc, and its length is stored in *out_len.
 * The caller must free it. When n is 0, *out_len is set to 0 and the returned
 * pointer may be NULL.
 *
 * Examples:
 *   size_t len;
 *   sort_third((int64_t[]){1, 2, 3}, 3, &len)
 *     returns {1, 2, 3}, len == 3
 *   sort_third((int64_t[]){5, 6, 3, 4, 8, 9, 2}, 7, &len)
 *     returns {2, 6, 3, 4, 8, 9, 5}, len == 7
 */
int64_t *sort_third(const int64_t *l, size_t n, size_t *out_len)
{
    *out_len = 0;
    if (n == 0) {
        return NULL;
    }

    size_t count = (n - 1) / 3 + 1;
    int64_t *result = malloc(n * sizeof *result);
    int64_t *thirds = malloc(count * sizeof *thirds);
    if (result == NULL || thirds == NULL) {
        free(result);
        free(thirds);
        return NULL;
    }

    for (size_t i = 0; i < count; i++) {
        thirds[i] = l[3 * i];
    }
    qsort(thirds, count, sizeof *thirds, compare_int64);

    for (size_t i = 0; i < n; i++) {
        result[i] = (i % 3 == 0) ? thirds[i / 3] : l[i];
    }

    free(thirds);
    *out_len = n;
    return result;
}
