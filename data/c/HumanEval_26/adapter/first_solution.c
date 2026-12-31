#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/**
 * From an array of integers, remove all elements that occur more than once.
 * Keep the order of the elements left the same as in the input.
 *
 * numbers:      the input array, which is not modified
 * count:        the number of elements in numbers (may be 0)
 * result_count: receives the number of elements in the returned array
 *
 * Returns a new array allocated with malloc, which the caller must free.
 * When no element is left, *result_count is set to 0 and the returned pointer
 * may be NULL.
 *
 * Example:
 *   size_t n;
 *   int64_t *r = remove_duplicates((int64_t[]){1, 2, 3, 2, 4}, 5, &n);
 *   // r is {1, 3, 4}, n is 3
 */
int64_t *remove_duplicates(const int64_t *numbers, size_t count, size_t *result_count)
{
    *result_count = 0;
    if (count == 0) {
        return NULL;
    }

    int64_t *result = malloc(count * sizeof *result);
    if (result == NULL) {
        abort();
    }

    size_t kept = 0;
    for (size_t i = 0; i < count; i++) {
        size_t occurrences = 0;
        for (size_t j = 0; j < count && occurrences < 2; j++) {
            if (numbers[j] == numbers[i]) {
                occurrences++;
            }
        }
        if (occurrences == 1) {
            result[kept++] = numbers[i];
        }
    }

    *result_count = kept;
    return result;
}
