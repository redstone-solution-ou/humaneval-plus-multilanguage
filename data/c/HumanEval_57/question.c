#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

/*
 * Return true if the n elements of the array l are monotonically increasing
 * or decreasing. Equal neighbours are allowed in both directions, and an
 * empty array is monotonic.
 *
 * Examples:
 *   monotonic((int64_t[]){1, 2, 4, 20}, 4)   => true
 *   monotonic((int64_t[]){1, 20, 4, 10}, 4)  => false
 *   monotonic((int64_t[]){4, 1, 0, -10}, 4)  => true
 */
bool monotonic(const int64_t *l, size_t n)
{
    (void)l;
    (void)n;
    return false;
}
