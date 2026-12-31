#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Given a positive integer n, make a pile of n levels of stones.
 *
 * The first level has n stones.
 * The number of stones in the next level is:
 *   - the next odd number if n is odd.
 *   - the next even number if n is even.
 *
 * Returns an array with the number of stones in each level, where the element
 * at index i is the number of stones in level (i + 1). The array is allocated
 * with malloc, and the caller must free it. The number of elements is stored
 * in *out_len.
 *
 * Examples:
 *   size_t len;
 *   make_a_pile(3, &len) returns {3, 5, 7}, and len is 3
 */
int64_t *make_a_pile(int64_t n, size_t *out_len);

int64_t *make_a_pile(int64_t n, size_t *out_len)
{
    *out_len = 0;
    if (n <= 0) {
        return NULL;
    }

    int64_t *levels = malloc((size_t)n * sizeof *levels);
    if (levels == NULL) {
        return NULL;
    }

    for (int64_t i = 0; i < n; i++) {
        levels[i] = n + 2 * i;
    }
    *out_len = (size_t)n;
    return levels;
}
