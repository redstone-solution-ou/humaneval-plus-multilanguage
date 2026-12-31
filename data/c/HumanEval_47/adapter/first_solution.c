#include <stddef.h>
#include <stdlib.h>

static int compare_doubles(const void *a, const void *b)
{
    double x = *(const double *)a;
    double y = *(const double *)b;
    return (x > y) - (x < y);
}

/*
 * Return the median of the n elements of the array l.
 *
 * The elements are in any order. When n is even, the median is the mean of
 * the two middle elements in sorted order. n is at least 1. The array l is
 * not modified.
 *
 * Examples:
 *   median((const double[]){3, 1, 2, 4, 5}, 5)             returns 3.0
 *   median((const double[]){-10, 4, 6, 1000, 10, 20}, 6)   returns 8.0
 */
double median(const double *l, size_t n)
{
    double *sorted = malloc(n * sizeof *sorted);
    if (sorted == NULL) {
        abort();
    }
    for (size_t i = 0; i < n; i++) {
        sorted[i] = l[i];
    }
    qsort(sorted, n, sizeof *sorted, compare_doubles);

    double result;
    if (n % 2 == 1) {
        result = sorted[n / 2];
    } else {
        result = (sorted[n / 2 - 1] + sorted[n / 2]) / 2.0;
    }
    free(sorted);
    return result;
}
