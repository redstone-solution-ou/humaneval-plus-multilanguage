#include <cstdint>
#include <stdexcept>

/// Returns the largest prime factor of `n`.
///
/// Assumes that `n > 1` and that `n` is not a prime.
///
/// Examples:
///   largest_prime_factor(13195) == 29
///   largest_prime_factor(2048) == 2
std::int64_t largest_prime_factor(std::int64_t n) {
    std::int64_t largest = 1;
    for (std::int64_t p = 2; p <= n / p; ++p) {
        while (n % p == 0) {
            largest = p;
            n /= p;
        }
    }
    // Any remainder above 1 is a prime that is at least as large as the
    // factors that were divided out.
    return n > 1 ? n : largest;
}
