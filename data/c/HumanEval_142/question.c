#include <stddef.h>
#include <stdint.h>

/*
 * Return the sum of the n integers of lst after this transformation:
 *   - an entry whose index is a multiple of 3 is squared;
 *   - an entry whose index is a multiple of 4 and not a multiple of 3 is cubed;
 *   - every other entry is left unchanged.
 * Indexes start at 0. The array itself is not modified. The sum of an empty
 * array (n == 0) is 0.
 *
 * The final sum always fits in an int64_t, but a single square or cube, or a
 * partial sum, may not.
 *
 * Examples:
 *   lst = {1, 2, 3}, n = 3            the result is 6
 *   lst = {}, n = 0                   the result is 0
 *   lst = {-1, -5, 2, -1, -5}, n = 5  the result is -126
 */
int64_t sum_squares(const int64_t *lst, size_t n)
{
    (void)lst;
    (void)n;
    return 0;
}
