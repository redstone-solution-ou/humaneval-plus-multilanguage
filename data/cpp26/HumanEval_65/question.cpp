#include <cstdint>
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
    throw std::logic_error("not implemented");
}
