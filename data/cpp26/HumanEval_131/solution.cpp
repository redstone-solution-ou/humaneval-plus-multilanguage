#include <cstdint>
#include <stdexcept>

/// Given a positive integer n, returns the product of its odd digits.
/// Returns 0 if all digits are even.
///
/// For example:
///   digits(1)   == 1
///   digits(4)   == 0
///   digits(235) == 15
std::int64_t digits(std::int64_t n) {
    std::int64_t product = 1;
    bool has_odd = false;
    for (; n > 0; n /= 10) {
        const std::int64_t digit = n % 10;
        if (digit % 2 != 0) {
            product *= digit;
            has_odd = true;
        }
    }
    return has_odd ? product : 0;
}
