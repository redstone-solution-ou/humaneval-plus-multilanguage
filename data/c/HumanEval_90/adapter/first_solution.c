#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

/*
 * Finds the 2nd smallest distinct element of the array lst of len integers.
 *
 * If there is such an element, stores it in *out and returns true.
 * Otherwise returns false and leaves *out unchanged.
 * The array is not modified. When len is 0, lst is not read.
 *
 * Examples:
 *   next_smallest((int64_t[]){1, 2, 3, 4, 5}, 5, &out) returns true, out == 2
 *   next_smallest((int64_t[]){5, 1, 4, 3, 2}, 5, &out) returns true, out == 2
 *   next_smallest(NULL, 0, &out) returns false
 *   next_smallest((int64_t[]){1, 1}, 2, &out) returns false
 */
bool next_smallest(const int64_t *lst, size_t len, int64_t *out)
{
    if (len == 0) {
        return false;
    }

    int64_t smallest = lst[0];
    int64_t second = 0;
    bool found = false;

    for (size_t i = 1; i < len; i++) {
        int64_t x = lst[i];
        if (x < smallest) {
            second = smallest;
            smallest = x;
            found = true;
        } else if (x > smallest && (!found || x < second)) {
            second = x;
            found = true;
        }
    }

    if (found) {
        *out = second;
    }
    return found;
}
