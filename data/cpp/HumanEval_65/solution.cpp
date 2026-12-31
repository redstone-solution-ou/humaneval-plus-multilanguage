#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <string>

/// Circularly shifts the decimal digits of the non-negative integer `x` to the
/// right by `shift` positions (`shift` >= 0), and returns the result as a
/// string. Leading zeros in the result are kept.
///
/// If `shift` is greater than the number of digits, returns the digits
/// reversed.
///
/// Examples:
///   circular_shift(12, 1) returns "21"
///   circular_shift(12, 2) returns "12"
std::string circular_shift(std::int64_t x, std::int64_t shift) {
    std::string digits = std::to_string(x);
    const auto n = static_cast<std::int64_t>(digits.size());
    if (shift > n) {
        std::reverse(digits.begin(), digits.end());
        return digits;
    }
    const auto split = static_cast<std::size_t>(n - shift);
    return digits.substr(split) + digits.substr(0, split);
}
