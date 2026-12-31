#include <cstdint>
#include <stdexcept>

/// Returns true if the given number is the product of exactly 3 prime numbers
/// (not necessarily distinct), and false otherwise.
///
/// The value of `a` is less than 100. It may be zero or negative, in which case
/// the result is false.
///
/// Example:
///   is_multiply_prime(30) == true
///   // 30 = 2 * 3 * 5
bool is_multiply_prime(std::int64_t a) {
    if (a < 2) {
        return false;
    }
    int factors = 0;
    for (std::int64_t p = 2; p <= a / p; ++p) {
        while (a % p == 0) {
            a /= p;
            ++factors;
        }
    }
    if (a > 1) {
        ++factors;
    }
    return factors == 3;
}
