#include <math.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Returns the sum of the squares of the n numbers in lst, where each number
 * is first rounded up to the nearest integer (its ceiling).
 *
 * lst is not modified. If n is 0, the result is 0.
 *
 * Examples:
 *   sum_squares((const double[]){1, 2, 3}, 3)       returns 14
 *   sum_squares((const double[]){1, 4, 9}, 3)       returns 98
 *   sum_squares((const double[]){1, 3, 5, 7}, 4)    returns 84
 *   sum_squares((const double[]){1.4, 4.2, 0}, 3)   returns 29
 *   sum_squares((const double[]){-2.4, 1, 1}, 3)    returns 6
 */
int64_t sum_squares(const double *lst, size_t n)
{
    (void)lst;
    (void)n;
    abort();
}
