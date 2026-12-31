#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

static int has_even_digit(int64_t value)
{
    do {
        if (value % 2 == 0) {
            return 1;
        }
        value /= 10;
    } while (value != 0);
    return 0;
}

static int compare_int64(const void *a, const void *b)
{
    int64_t lhs = *(const int64_t *)a;
    int64_t rhs = *(const int64_t *)b;
    return (lhs > rhs) - (lhs < rhs);
}

/*
 * Given an array x of n positive integers, return a sorted array of all the
 * elements that do not have any even digit.
 *
 * The returned array is sorted in increasing order. An element that occurs
 * several times in x occurs as many times in the result.
 *
 * The result is allocated with malloc and its length is stored in *out_len.
 * The caller frees it with free(). When the result is empty, *out_len is 0
 * and the returned pointer may be NULL. x is not modified, and it may be
 * NULL when n is 0.
 *
 * Examples:
 *   unique_digits((int64_t[]){15, 33, 1422, 1}, 4, &len)
 *     returns {1, 15, 33}, len == 3
 *   unique_digits((int64_t[]){152, 323, 1422, 10}, 4, &len)
 *     returns an empty array, len == 0
 */
int64_t *unique_digits(const int64_t *x, size_t n, size_t *out_len)
{
    *out_len = 0;
    if (n == 0) {
        return NULL;
    }

    int64_t *result = malloc(n * sizeof *result);
    if (result == NULL) {
        abort();
    }

    size_t count = 0;
    for (size_t i = 0; i < n; i++) {
        if (!has_even_digit(x[i])) {
            result[count++] = x[i];
        }
    }

    qsort(result, count, sizeof *result, compare_int64);
    *out_len = count;
    return result;
}
