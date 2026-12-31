#include <cstdint>
#include <stdexcept>

/// Returns true if the number x is a simple power of n, and false otherwise.
///
/// x is a simple power of n if there is an integer k >= 0 such that n
/// multiplied by itself k times equals x (n to the power k == x).
///
/// Examples:
///   is_simple_power(1, 4)  // => true
///   is_simple_power(2, 2)  // => true
///   is_simple_power(8, 2)  // => true
///   is_simple_power(3, 2)  // => false
///   is_simple_power(3, 1)  // => false
///   is_simple_power(5, 3)  // => false
bool is_simple_power(std::int64_t x, std::int64_t n) {
    if (x == 1) {
        return true;  // n^0
    }
    if (n == 0 || n == 1 || n == -1) {
        return x == n;  // the only power other than 1
    }
    if (x == 0) {
        return false;
    }
    // Here |n| >= 2: dividing cannot overflow, and the loop ends.
    while (x % n == 0) {
        x /= n;
    }
    return x == 1;
}
