#include <stddef.h>
#include <stdint.h>

/*
 * Returns the largest index of an element of arr which is not greater than
 * or equal to the element immediately preceding it. If no such element
 * exists, returns -1.
 *
 * arr holds n elements and does not contain duplicate values. n may be 0.
 * The array is not modified.
 *
 * Examples:
 *   can_arrange((double[]){1, 2, 4, 3, 5}, 5) == 3
 *   can_arrange((double[]){1, 2, 3}, 3) == -1
 */
int64_t can_arrange(const double *arr, size_t n)
{
    for (size_t i = n; i > 1; i--) {
        if (arr[i - 1] < arr[i - 2]) {
            return (int64_t)(i - 1);
        }
    }
    return -1;
}
