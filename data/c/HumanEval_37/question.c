#include <stddef.h>
#include <stdlib.h>
#include <string.h>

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
    (void)l;
    (void)n;
    return NULL;
}
