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
 * Return the sorted unique common elements of two arrays.
 *
 * l1 holds l1_len elements and l2 holds l2_len elements; neither array is
 * modified. The result is in ascending order, without duplicates, in a buffer
 * allocated with malloc, and its length is stored in *out_len. The caller
 * frees the buffer. When there are no common elements, *out_len is 0 and the
 * returned pointer may be NULL.
 *
 * Examples:
 *   common((int64_t[]){1, 4, 3, 34, 653, 2, 5}, 7,
 *          (int64_t[]){5, 7, 1, 5, 9, 653, 121}, 7, &n)
 *     returns {1, 5, 653}, n == 3
 *   common((int64_t[]){5, 3, 2, 8}, 4, (int64_t[]){3, 2}, 2, &n)
 *     returns {2, 3}, n == 2
 */
int64_t *common(const int64_t *l1, size_t l1_len, const int64_t *l2, size_t l2_len, size_t *out_len)
{
    *out_len = 0;
    if (l1_len == 0 || l2_len == 0) {
        return NULL;
    }

    int64_t *result = malloc(l1_len * sizeof *result);
    if (result == NULL) {
        abort();
    }

    /* Keep the elements of l1 that are also in l2. */
    size_t kept = 0;
    for (size_t i = 0; i < l1_len; i++) {
        for (size_t j = 0; j < l2_len; j++) {
            if (l1[i] == l2[j]) {
                result[kept++] = l1[i];
                break;
            }
        }
    }

    qsort(result, kept, sizeof *result, compare_int64);

    /* Remove the duplicates, which are now adjacent. */
    size_t unique = 0;
    for (size_t i = 0; i < kept; i++) {
        if (unique == 0 || result[unique - 1] != result[i]) {
            result[unique++] = result[i];
        }
    }

    *out_len = unique;
    return result;
}
