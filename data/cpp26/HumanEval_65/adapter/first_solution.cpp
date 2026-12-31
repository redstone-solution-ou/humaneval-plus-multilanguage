#include <algorithm>
#include <cstdint>
#include <iterator>
#include <stdexcept>
#include <string>

/// Circularly shifts the decimal digits of the integer `x` to the right by
/// `shift` positions and returns the result as a string.
///
/// If `shift` is greater than the number of digits, returns the digits reversed.
///
/// Both `x` and `shift` are non-negative.
///
/// Examples:
///   circular_shift(12, 1) == "21"
///   circular_shift(12, 2) == "12"
std::string circular_shift(std::int64_t x, std::int64_t shift) {
    std::string digits = std::to_string(x);
    if (shift > std::ssize(digits)) {
        std::ranges::reverse(digits);
    } else {
        std::ranges::rotate(digits, digits.end() - shift);
    }
    return digits;
}
