#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <string>

/// Changes the numerical base of the non-negative input number `x` to `base`.
///
/// Returns the string representation of `x` after the conversion.
/// Base numbers are less than 10 (and at least 2).
///
/// Examples:
///   change_base(8, 3) returns "22"
///   change_base(8, 2) returns "1000"
///   change_base(7, 2) returns "111"
std::string change_base(std::int64_t x, std::int64_t base) {
    throw std::logic_error("not implemented");
}
