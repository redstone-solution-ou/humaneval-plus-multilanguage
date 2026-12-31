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
    *out_count = 0;
    if (count == 0) {
        return NULL;
    }

    double *result = malloc(count * sizeof *result);
    if (result == NULL) {
        return NULL;
    }

    double min = numbers[0];
    double max = numbers[0];
    for (size_t i = 1; i < count; i++) {
        if (numbers[i] < min) {
            min = numbers[i];
        }
        if (numbers[i] > max) {
            max = numbers[i];
        }
    }

    for (size_t i = 0; i < count; i++) {
        result[i] = (numbers[i] - min) / (max - min);
    }
    *out_count = count;
    return result;
}
