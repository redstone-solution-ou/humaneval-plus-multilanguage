#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

static int compare_ascending(const void *a, const void *b)
{
    int64_t x = *(const int64_t *)a;
    int64_t y = *(const int64_t *)b;
    return (x > y) - (x < y);
}

static int compare_descending(const void *a, const void *b)
{
    return compare_ascending(b, a);
}

/*
 * Given an array of `size` non-negative integers, return a sorted copy of it.
 *
 * The copy is sorted in ascending order if the sum of the first and the last
 * elements of the given array is odd, and in descending order if that sum is
 * even.
 *
 * The given array must not be changed. It may be NULL when `size` is 0.
 *
 * The result is a new buffer allocated with malloc, and its number of elements
 * is stored in `*out_size`. The caller must free the buffer. When the result
 * is empty, `*out_size` is 0 and the returned pointer may be NULL.
 *
 * Examples:
 *   sort_array of {} (size 0)            => {} (*out_size == 0)
 *   sort_array of {5}                    => {5}
 *   sort_array of {2, 4, 3, 0, 1, 5}     => {0, 1, 2, 3, 4, 5}
 *   sort_array of {2, 4, 3, 0, 1, 5, 6}  => {6, 5, 4, 3, 2, 1, 0}
 */
int64_t *sort_array(const int64_t *array, size_t size, size_t *out_size)
{
    *out_size = 0;
    if (size == 0) {
        return NULL;
    }

    int64_t *result = malloc(size * sizeof *result);
    if (result == NULL) {
        abort();
    }
    for (size_t i = 0; i < size; i++) {
        result[i] = array[i];
    }

    /* The parity of the sum, without computing a sum that could overflow. */
    int sum_is_odd = (int)((array[0] ^ array[size - 1]) & 1);
    qsort(result, size, sizeof *result,
          sum_is_odd ? compare_ascending : compare_descending);

    *out_size = size;
    return result;
}
