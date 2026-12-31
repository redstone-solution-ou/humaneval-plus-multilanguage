#include <stdint.h>

/**
 * Return 2^n modulo p (be aware of numerics: 2^n itself quickly
 * overflows every integer type).
 *
 * n is non-negative and p is positive. The result is in the range [0, p - 1].
 *
 * Examples:
 *   modp(3, 5)      returns 3
 *   modp(1101, 101) returns 2
 *   modp(0, 101)    returns 1
 *   modp(3, 11)     returns 8
 *   modp(100, 101)  returns 1
 */
int64_t modp(int64_t n, int64_t p)
{
    (void)n;
    (void)p;
    return 0;
}
