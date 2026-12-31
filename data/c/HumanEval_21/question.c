#include <stddef.h>
#include <stdlib.h>

/*
 * Given an array of `count` numbers (at least two elements), apply a linear
 * transform to it, such that the smallest number becomes 0 and the largest
 * becomes 1.
 *
 * Returns a newly allocated array with the transformed numbers, in the same
 * order as the input, and stores its length in *out_count. The input array is
 * not modified. The caller must release the result with free().
 *
 * Example:
 *   size_t n;
 *   double *r = rescale_to_unit((double[]){1.0, 2.0, 3.0, 4.0, 5.0}, 5, &n);
 *   // r is {0.0, 0.25, 0.5, 0.75, 1.0}, n is 5
 *   free(r);
 */
double *rescale_to_unit(const double *numbers, size_t count, size_t *out_count)
{
    (void)numbers;
    (void)count;
    *out_count = 0;
    return NULL;
}
