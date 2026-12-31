#include <math.h>
#include <stddef.h>

/* A pair of numbers in order: smaller <= larger. */
typedef struct {
    double smaller;
    double larger;
} ClosestPair;

static ClosestPair make_pair(double a, double b)
{
    return a <= b ? (ClosestPair){a, b} : (ClosestPair){b, a};
}

/*
 * From the array numbers of count elements (count is at least two), select the
 * two elements that are the closest to each other and return them in order
 * (smaller number, larger number).
 *
 * If several pairs are equally close, return the one that comes first when the
 * pairs numbers[i], numbers[j] (i < j) are ordered by i, then by j.
 *
 * The array is not modified.
 *
 * Examples:
 *   find_closest_elements((const double[]){1.0, 2.0, 3.0, 4.0, 5.0, 2.2}, 6)
 *     returns {2.0, 2.2}
 *   find_closest_elements((const double[]){1.0, 2.0, 3.0, 4.0, 5.0, 2.0}, 6)
 *     returns {2.0, 2.0}
 */
ClosestPair find_closest_elements(const double *numbers, size_t count)
{
    ClosestPair best = make_pair(numbers[0], numbers[1]);
    double best_distance = fabs(numbers[0] - numbers[1]);

    for (size_t i = 0; i < count; i++) {
        for (size_t j = i + 1; j < count; j++) {
            double distance = fabs(numbers[i] - numbers[j]);
            if (distance < best_distance) {
                best_distance = distance;
                best = make_pair(numbers[i], numbers[j]);
            }
        }
    }
    return best;
}
