#include <cstdint>
#include <format>
#include <string>

/// Given a non-negative integer `n`, return the sum of its decimal digits,
/// written in binary.
///
/// Examples:
///   solve(1000) returns "1"     (the sum of the digits is 1)
///   solve(150)  returns "110"   (the sum of the digits is 6)
///   solve(147)  returns "1100"  (the sum of the digits is 12)
///
/// Constraints: 0 <= n <= 10000.
///
/// Returns a string of binary digits, with no prefix and no leading zeros
/// (the result for a sum of 0 is "0").
std::string solve(std::int64_t n) {
    std::int64_t sum = 0;
    for (; n > 0; n /= 10) {
        sum += n % 10;
    }
    return std::format("{:b}", sum);
}
