#include <stdint.h>

/*
 * Return the largest prime factor of n.
 * Assume that n > 1 and that n is not a prime.
 *
 * Examples:
 *   largest_prime_factor(13195) => 29
 *   largest_prime_factor(2048)  => 2
 */
int64_t largest_prime_factor(int64_t n);

int64_t largest_prime_factor(int64_t n)
{
    int64_t largest = 1;

    for (int64_t p = 2; p <= n / p; p++) {
        while (n % p == 0) {
            largest = p;
            n /= p;
        }
    }

    /* What remains is either 1 or a prime not smaller than any factor found. */
    return n > 1 ? n : largest;
}
