#include <cstdint>
#include <stdexcept>

namespace {

// The unit digit of n, in 0..9, for any sign of n.
std::int64_t unit_digit(std::int64_t n) {
    const std::int64_t digit = n % 10;
    return digit < 0 ? -digit : digit;
}

}  // namespace

/// Returns the product of the unit digits of two integers.
///
/// The sign of the arguments is ignored: the unit digit of -15 is 5.
/// The input is always valid.
///
/// Examples:
///   multiply(148, 412) returns 16
///   multiply(19, 28) returns 72
///   multiply(2020, 1851) returns 0
///   multiply(14, -15) returns 20
std::int64_t multiply(std::int64_t a, std::int64_t b) {
    return unit_digit(a) * unit_digit(b);
}
