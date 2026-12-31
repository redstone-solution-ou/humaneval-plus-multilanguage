#include <stdint.h>

/*
 * Returns the largest divisor of n that is smaller than n.
 *
 * n is at least 2.
 *
 * Example:
 *   largest_divisor(15) returns 5
 */
int64_t largest_divisor(int64_t n)
{
    /* The largest proper divisor is n divided by its smallest prime factor. */
    for (int64_t d = 2; d <= n / d; d++) {
        if (n % d == 0) {
            return n / d;
        }
    }
    return 1;
}
