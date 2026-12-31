#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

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
    (void)lst;
    (void)len;
    (void)out;
    /* TODO: implement */
    abort();
}
