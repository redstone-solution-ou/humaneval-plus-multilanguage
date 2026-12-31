#include <cstdint>
#include <stdexcept>

/// For a given number n, find the largest number that divides n evenly,
/// smaller than n.
///
/// Examples:
///   largest_divisor(15) == 5
std::int64_t largest_divisor(std::int64_t n) {
    // The largest proper divisor is n divided by its smallest prime factor.
    for (std::int64_t d = 2; d <= n / d; ++d) {
        if (n % d == 0) {
            return n / d;
        }
    }
    return 1;
}
