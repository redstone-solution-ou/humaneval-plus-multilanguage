#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <string>
#include <vector>

// Sum of the decimal digits of n. The leading digit of a negative number
// counts as negative: -12 gives -1 + 2 = 1.
static int digit_sum(std::int64_t n) {
    const std::string digits = std::to_string(n);
    const bool negative = digits[0] == '-';
    const std::size_t first = negative ? 1 : 0;
    int sum = digits[first] - '0';
    if (negative) {
        sum = -sum;
    }
    for (std::size_t i = first + 1; i < digits.size(); ++i) {
        sum += digits[i] - '0';
    }
    return sum;
}

/// Returns the given integers sorted in ascending order according to the sum
/// of their digits.
///
/// Note: if there are several items with similar sum of their digits, order
/// them based on their index in the original vector.
///
/// For example:
///   order_by_points({1, 11, -1, -11, -12}) == {-1, -11, 1, -12, 11}
///   order_by_points({}) == {}
std::vector<std::int64_t> order_by_points(const std::vector<std::int64_t>& nums) {
    std::vector<std::int64_t> result = nums;
    std::stable_sort(result.begin(), result.end(),
                     [](std::int64_t a, std::int64_t b) {
                         return digit_sum(a) < digit_sum(b);
                     });
    return result;
}
