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
    (void)l;
    (void)n;
    abort(); /* TODO: implement */
}
