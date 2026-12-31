#include <math.h>
#include <stddef.h>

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
    if (count == 0) {
        return 0.0;
    }

    double sum = 0.0;
    for (size_t i = 0; i < count; i++) {
        sum += numbers[i];
    }
    const double mean = sum / (double)count;

    double deviation = 0.0;
    for (size_t i = 0; i < count; i++) {
        deviation += fabs(numbers[i] - mean);
    }
    return deviation / (double)count;
}
