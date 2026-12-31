#include <stddef.h>

/**
 * Return the maximum element of an array.
 *
 * numbers: the array to search; it is not modified.
 * count:   the number of elements in the array, at least 1.
 *
 * Examples:
 *   max_element((double[]){1, 2, 3}, 3)
 *     returns 3
 *   max_element((double[]){5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10}, 11)
 *     returns 123
 */
double max_element(const double *numbers, size_t count)
{
    double max = numbers[0];
    for (size_t i = 1; i < count; i++) {
        if (numbers[i] > max) {
            max = numbers[i];
        }
    }
    return max;
}
