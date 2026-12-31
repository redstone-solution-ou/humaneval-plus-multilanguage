#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

/* (a * b) mod m, for a, b < m < 2^63. */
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

/* (base ^ exp) mod m, for m < 2^63. */
static uint64_t pow_mod(uint64_t base, uint64_t exp, uint64_t m)
{
    uint64_t result = 1 % m;
    base %= m;
    while (exp > 0) {
        if (exp & 1) {
            result = mul_mod(result, base, m);
        }
        base = mul_mod(base, base, m);
        exp >>= 1;
    }
    return result;
}

/* Miller-Rabin test; these bases make it deterministic for 64-bit integers. */
static bool is_prime(uint64_t n)
{
    static const uint64_t bases[] = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37};
    const size_t count = sizeof bases / sizeof bases[0];

    if (n < 2) {
        return false;
    }
    for (size_t i = 0; i < count; i++) {
        if (n % bases[i] == 0) {
            return n == bases[i];
        }
    }

    uint64_t d = n - 1;
    int s = 0;
    while (d % 2 == 0) {
        d /= 2;
        s++;
    }

    for (size_t i = 0; i < count; i++) {
        uint64_t x = pow_mod(bases[i], d, n);
        if (x == 1 || x == n - 1) {
            continue;
        }
        bool composite = true;
        for (int r = 1; r < s; r++) {
            x = mul_mod(x, x, n);
            if (x == n - 1) {
                composite = false;
                break;
            }
        }
        if (composite) {
            return false;
        }
    }
    return true;
}

/*
 * Return the n-th number that is both a Fibonacci number and a prime.
 *
 * n is 1-based, and 1 <= n <= 12, so that the result fits in an int64_t.
 *
 * Examples:
 *   prime_fib(1) returns 2
 *   prime_fib(2) returns 3
 *   prime_fib(3) returns 5
 *   prime_fib(4) returns 13
 *   prime_fib(5) returns 89
 */
int64_t prime_fib(int64_t n)
{
    int64_t a = 1;
    int64_t b = 2;
    for (;;) {
        if (is_prime((uint64_t)b)) {
            n--;
            if (n <= 0) {
                return b;
            }
        }
        int64_t next = a + b;
        a = b;
        b = next;
    }
}
