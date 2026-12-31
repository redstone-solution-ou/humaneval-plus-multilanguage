#include <cstdint>
#include <stdexcept>

/// Returns true if the given number is prime, and false otherwise.
///
/// Numbers less than 2 (including negative numbers) are not prime.
///
/// Examples:
///   is_prime(6)     // => false
///   is_prime(101)   // => true
///   is_prime(11)    // => true
///   is_prime(13441) // => true
///   is_prime(61)    // => true
///   is_prime(4)     // => false
///   is_prime(1)     // => false
bool is_prime(std::int64_t n) {
    if (n < 2) {
        return false;
    }
    if (n < 4) {
        return true;
    }
    if (n % 2 == 0 || n % 3 == 0) {
        return false;
    }
    // Every prime above 3 has the form 6k - 1 or 6k + 1.
    for (std::int64_t d = 5; d <= n / d; d += 6) {
        if (n % d == 0 || n % (d + 2) == 0) {
            return false;
        }
    }
    return true;
}
