#include <stdint.h>

/* Return a * b modulo m without overflow, for a < m, b < m and m < 2^63. */
static uint64_t mul_mod(uint64_t a, uint64_t b, uint64_t m)
{
    uint64_t result = 0;
    while (b > 0) {
        if (b & 1) {
            result = (result + a) % m;
        }
        a = (a + a) % m;
        b >>= 1;
    }
    return result;
}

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
    uint64_t m = (uint64_t)p;
    uint64_t result = 1 % m;
    uint64_t base = 2 % m;

    while (n > 0) {
        if (n & 1) {
            result = mul_mod(result, base, m);
        }
        base = mul_mod(base, base, m);
        n >>= 1;
    }
    return (int64_t)result;
}
