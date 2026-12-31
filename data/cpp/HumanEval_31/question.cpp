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
    throw std::logic_error("not implemented");
}
