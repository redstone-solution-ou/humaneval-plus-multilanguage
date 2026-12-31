#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <vector>

// Sum of the digits of n, where the leading digit carries the sign of n.
static std::int64_t signed_digit_sum(std::int64_t n) {
    std::int64_t sum = 0;
    while (n / 10 != 0) {
        const std::int64_t digit = n % 10;
        sum += digit < 0 ? -digit : digit;
        n /= 10;
    }
    return sum + n;
}

/// Returns the number of elements of `arr` whose sum of digits is greater
/// than 0.
///
/// If a number is negative, then its first signed digit is negative:
/// for example, -123 has the signed digits -1, 2, and 3.
///
/// Examples:
///   count_nums({}) == 0
///   count_nums({-1, 11, -11}) == 1
///   count_nums({1, 1, 2}) == 3
std::int64_t count_nums(const std::vector<std::int64_t>& arr) {
    return std::count_if(arr.begin(), arr.end(), [](std::int64_t n) {
        return signed_digit_sum(n) > 0;
    });
}
