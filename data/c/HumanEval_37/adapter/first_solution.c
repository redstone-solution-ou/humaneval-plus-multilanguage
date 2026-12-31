#include <stddef.h>
#include <stdlib.h>
#include <string.h>

static int compare_doubles(const void *a, const void *b)
{
    double x = *(const double *)a;
    double y = *(const double *)b;
    return (x > y) - (x < y);
}

/*
 * Returns a new array l' of n elements such that l' is identical to l at the
 * odd indices, while its values at the even indices are equal to the values
 * at the even indices of l, but sorted in ascending order.
 *
 * Indices start at 0. The input array is not modified. The result has the same
 * length n as the input; it is allocated with malloc and the caller must free
 * it. If n is 0, the result has no elements and may be NULL.
 *
 * Examples:
 *   sort_even((double[]){1, 2, 3}, 3)     returns {1, 2, 3}
 *   sort_even((double[]){5, 6, 3, 4}, 4)  returns {3, 6, 5, 4}
 */
double *sort_even(const double *l, size_t n)
{
    if (n == 0) {
        return NULL;
    }

    size_t even_count = (n + 1) / 2;
    double *result = malloc(n * sizeof *result);
    double *evens = malloc(even_count * sizeof *evens);
    if (result == NULL || evens == NULL) {
        free(result);
        free(evens);
        return NULL;
    }

    memcpy(result, l, n * sizeof *result);
    for (size_t i = 0; i < even_count; i++) {
        evens[i] = l[2 * i];
    }
    qsort(evens, even_count, sizeof *evens, compare_doubles);
    for (size_t i = 0; i < even_count; i++) {
        result[2 * i] = evens[i];
    }

    free(evens);
    return result;
}
