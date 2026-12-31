#include <cstdint>
#include <stdexcept>

/// Returns true if the given number is prime, and false otherwise.
///
/// Numbers less than 2 (including negative numbers) are not prime.
///
/// Examples:
///   is_prime(6)      // returns false
///   is_prime(101)    // returns true
///   is_prime(11)     // returns true
///   is_prime(13441)  // returns true
///   is_prime(61)     // returns true
///   is_prime(4)      // returns false
///   is_prime(1)      // returns false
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
    // The comparison i <= n / i avoids the overflow of i * i.
    for (std::int64_t i = 5; i <= n / i; i += 6) {
        if (n % i == 0 || n % (i + 2) == 0) {
            return false;
        }
    }
    return true;
}
