#include <cstdint>
#include <stdexcept>
#include <string>

/// Converts the non-negative integer `x` to the numerical base `base`.
///
/// Returns the string representation of `x` after the conversion.
/// Base numbers are less than 10.
///
/// Examples:
///   change_base(8, 3) == "22"
///   change_base(8, 2) == "1000"
///   change_base(7, 2) == "111"
std::string change_base(std::int64_t x, std::int64_t base) {
    throw std::logic_error("not implemented");
}
