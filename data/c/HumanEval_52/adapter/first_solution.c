#include <stdbool.h>
#include <stddef.h>

/**
 * Return true if all l_len numbers in the array l are below the threshold t
 * (strictly less than t).
 *
 * The array is not modified. An empty array (l_len == 0) gives true.
 *
 * Examples:
 *   below_threshold((double[]){1, 2, 4, 10}, 4, 100)  returns true
 *   below_threshold((double[]){1, 20, 4, 10}, 4, 5)   returns false
 */
bool below_threshold(const double *l, size_t l_len, double t)
{
    for (size_t i = 0; i < l_len; i++) {
        if (l[i] >= t) {
            return false;
        }
    }
    return true;
}
