#include <stddef.h>
#include <stdlib.h>

/*
 * Return only the positive numbers of the array `numbers`, which holds `size`
 * elements, in their original order.
 *
 * The result is a new array allocated with malloc, and its length is stored in
 * *out_size. The caller must free it. When there are no positive numbers,
 * *out_size is 0 and the returned pointer may be NULL.
 *
 * Examples:
 *   size_t n;
 *   get_positive((double[]){-1, 2, -4, 5, 6}, 5, &n)
 *     returns {2, 5, 6}, n == 3
 *   get_positive((double[]){5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10}, 11, &n)
 *     returns {5, 3, 2, 3, 9, 123, 1}, n == 7
 */
double *get_positive(const double *numbers, size_t size, size_t *out_size)
{
    (void)numbers;
    (void)size;
    (void)out_size;
    /* TODO: implement */
    abort();
}
