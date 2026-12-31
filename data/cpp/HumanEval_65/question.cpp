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
    throw std::logic_error("not implemented");
}
