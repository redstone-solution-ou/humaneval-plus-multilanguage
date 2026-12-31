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
    if (x == 1) {
        return true;  // n^0
    }
    if (n == 0 || n == 1 || n == -1) {
        return x == n;  // the only other power of these bases
    }
    if (x == 0) {
        return false;
    }
    // Here |n| >= 2: dividing cannot overflow, and the loop terminates.
    while (x % n == 0) {
        x /= n;
    }
    return x == 1;
}
