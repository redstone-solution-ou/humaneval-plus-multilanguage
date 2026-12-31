#include <math.h>
#include <stddef.h>

/* A pair of numbers in order: smaller <= larger. */
typedef struct {
    double smaller;
    double larger;
} ClosestPair;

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
    (void)numbers;
    (void)count;
    return (ClosestPair){0.0, 0.0};
}
