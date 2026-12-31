#include <math.h>
#include <stdbool.h>
#include <stddef.h>

/**
 * Check if, in the given array of numbers, any two numbers are closer to each
 * other than the given threshold.
 *
 * numbers:     array of numbers_len values (not modified; may be empty)
 * numbers_len: number of elements in numbers
 * threshold:   the distance to compare against
 *
 * Returns true if two elements at different positions are at a distance
 * strictly less than threshold, and false otherwise.
 *
 * Examples:
 *   has_close_elements((const double[]){1.0, 2.0, 3.0}, 3, 0.5)
 *     => false
 *   has_close_elements((const double[]){1.0, 2.8, 3.0, 4.0, 5.0, 2.0}, 6, 0.3)
 *     => true
 */
bool has_close_elements(const double *numbers, size_t numbers_len, double threshold)
{
    for (size_t i = 0; i < numbers_len; i++) {
        for (size_t j = i + 1; j < numbers_len; j++) {
            if (fabs(numbers[i] - numbers[j]) < threshold) {
                return true;
            }
        }
    }
    return false;
}
