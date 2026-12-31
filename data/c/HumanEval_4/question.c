#include <stddef.h>
#include <stdlib.h>

/*
 * Calculates the Mean Absolute Deviation of the `count` values in `numbers`
 * around the mean of this data set.
 *
 * Mean Absolute Deviation is the average absolute difference between each
 * element and a centerpoint (the mean in this case):
 *
 *     MAD = average | x - x_mean |
 *
 * The input array is not modified.
 *
 * Example:
 *     const double numbers[] = {1.0, 2.0, 3.0, 4.0};
 *     mean_absolute_deviation(numbers, 4);  // returns 1.0
 */
double mean_absolute_deviation(const double *numbers, size_t count);

double mean_absolute_deviation(const double *numbers, size_t count)
{
    (void)numbers;
    (void)count;
    abort();
}
