#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * From a given array of integers, generate an array of the rolling maximum
 * element found until the given moment in the sequence.
 *
 * numbers holds size elements and must not be modified. The number of elements
 * of the result is stored in *out_size.
 *
 * Returns an array allocated with malloc, which the caller must free. When the
 * result is empty, *out_size is 0 and the returned pointer may be NULL.
 *
 * Example:
 *   int64_t numbers[] = {1, 2, 3, 2, 3, 4, 2};
 *   size_t out_size;
 *   int64_t *result = rolling_max(numbers, 7, &out_size);
 *   // result is {1, 2, 3, 3, 3, 4, 4}, out_size is 7
 *   free(result);
 */
int64_t *rolling_max(const int64_t *numbers, size_t size, size_t *out_size)
{
    *out_size = 0;
    if (size == 0) {
        return NULL;
    }

    int64_t *result = malloc(size * sizeof *result);
    if (result == NULL) {
        return NULL;
    }

    int64_t max = numbers[0];
    for (size_t i = 0; i < size; i++) {
        if (numbers[i] > max) {
            max = numbers[i];
        }
        result[i] = max;
    }

    *out_size = size;
    return result;
}
