#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <string>

/// Returns the sum of the decimal digits of `n`, written in binary.
///
/// The result is a string of the characters '0' and '1', with no prefix and
/// no leading zeros. The result is "0" when the sum is 0.
///
/// Examples:
///   solve(1000) == "1"     // the sum of the digits is 1
///   solve(150) == "110"    // the sum of the digits is 6
///   solve(147) == "1100"   // the sum of the digits is 12
///
/// Constraints: 0 <= n <= 10000.
std::string solve(std::int64_t n) {
    std::int64_t sum = 0;
    for (; n > 0; n /= 10) {
        sum += n % 10;
    }
    if (sum == 0) {
        return "0";
    }
    std::string bits;
    for (; sum > 0; sum /= 2) {
        bits.push_back(sum % 2 == 0 ? '0' : '1');
    }
    std::reverse(bits.begin(), bits.end());
    return bits;
}
