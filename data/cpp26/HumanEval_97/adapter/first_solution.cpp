#include <cstdint>
#include <stdexcept>

/// Returns the unit digit of `n`, ignoring its sign.
static constexpr std::int64_t unit_digit(std::int64_t n) {
    const std::int64_t digit = n % 10;
    return digit < 0 ? -digit : digit;
}

/// Returns the product of the unit digits of the integers `a` and `b`.
///
/// The unit digit of a negative number is the last digit of its absolute
/// value, so the result is never negative. The input is always valid.
///
/// Examples:
///   multiply(148, 412)   returns 16
///   multiply(19, 28)     returns 72
///   multiply(2020, 1851) returns 0
///   multiply(14, -15)    returns 20
std::int64_t multiply(std::int64_t a, std::int64_t b) {
    return unit_digit(a) * unit_digit(b);
}
