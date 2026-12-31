#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * triples_sum_to_zero takes an array l of n integers as an input.
 * It returns true if there are three distinct elements in the array (that is,
 * elements at three different positions) that sum to zero, and false otherwise.
 *
 * The array is not modified. n may be 0. The sum of any three elements fits
 * in an int64_t.
 *
 * Examples:
 *   triples_sum_to_zero((int64_t[]){1, 3, 5, 0}, 4)         => false
 *   triples_sum_to_zero((int64_t[]){1, 3, -2, 1}, 4)        => true
 *   triples_sum_to_zero((int64_t[]){1, 2, 3, 7}, 4)         => false
 *   triples_sum_to_zero((int64_t[]){2, 4, -5, 3, 9, 7}, 6)  => true
 *   triples_sum_to_zero((int64_t[]){1}, 1)                  => false
 */
bool triples_sum_to_zero(const int64_t *l, size_t n)
{
    for (size_t i = 0; i < n; i++) {
        for (size_t j = i + 1; j < n; j++) {
            for (size_t k = j + 1; k < n; k++) {
                if (l[i] + l[j] + l[k] == 0) {
                    return true;
                }
            }
        }
    }
    return false;
}
