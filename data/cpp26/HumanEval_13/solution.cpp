#include <cstdint>
#include <stdexcept>

/// Returns the greatest common divisor of the two integers a and b.
///
/// Examples:
///   greatest_common_divisor(3, 5)    // returns 1
///   greatest_common_divisor(25, 15)  // returns 5
std::int64_t greatest_common_divisor(std::int64_t a, std::int64_t b) {
    while (b != 0) {
        const std::int64_t remainder = a % b;
        a = b;
        b = remainder;
    }
    return a < 0 ? -a : a;
}
