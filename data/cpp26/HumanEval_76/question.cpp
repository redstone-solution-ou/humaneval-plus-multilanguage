#include <cstdint>
#include <stdexcept>

/// Returns true if the number `x` is a simple power of `n`, and false in
/// other cases.
///
/// `x` is a simple power of `n` if there is a non-negative integer `k` such
/// that `n` raised to the power `k` equals `x`.
///
/// Examples:
///   is_simple_power(1, 4) == true
///   is_simple_power(2, 2) == true
///   is_simple_power(8, 2) == true
///   is_simple_power(3, 2) == false
///   is_simple_power(3, 1) == false
///   is_simple_power(5, 3) == false
bool is_simple_power(std::int64_t x, std::int64_t n) {
    throw std::logic_error("not implemented");
}
