#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Given a non-empty array lst of len integers, return the sum of the even
 * elements that are at odd indices (indices start at 0).
 *
 * The array is not modified.
 *
 * Examples:
 *     add((int64_t[]){4, 2, 6, 7}, 4) => 2
 */
int64_t add(const int64_t *lst, size_t len)
{
    int64_t sum = 0;
    for (size_t i = 1; i < len; i += 2) {
        if (lst[i] % 2 == 0) {
            sum += lst[i];
        }
    }
    return sum;
}
