#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/*
 * Return the sorted unique elements of an array, in ascending order.
 *
 * l:       the input array of l_len elements; it must not be modified.
 * l_len:   the number of elements in l (may be 0).
 * out_len: receives the number of elements in the returned array.
 *
 * Returns a newly allocated array (malloc) that the caller must free.
 * If the result is empty, *out_len is 0 and the returned pointer may be NULL.
 *
 * Example:
 *   int64_t l[] = {5, 3, 5, 2, 3, 3, 9, 0, 123};
 *   size_t n;
 *   int64_t *r = unique(l, 9, &n);
 *   // r is {0, 2, 3, 5, 9, 123}, n is 6
 *   free(r);
 */
int64_t *unique(const int64_t *l, size_t l_len, size_t *out_len)
{
    (void)l;
    (void)l_len;
    *out_len = 0;
    return NULL;
}
