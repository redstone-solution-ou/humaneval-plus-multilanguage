#include <algorithm>
#include <cstdint>
#include <functional>
#include <vector>

// Sum of the decimal digits of n, where the leading digit of a negative number
// is counted as negative.
static std::int64_t signed_digit_sum(std::int64_t n) {
    // Unsigned negation is well defined even for the minimum int64 value.
    std::uint64_t magnitude = static_cast<std::uint64_t>(n);
    if (n < 0) {
        magnitude = 0 - magnitude;
    }
    std::int64_t sum = 0;
    while (magnitude >= 10) {
        sum += static_cast<std::int64_t>(magnitude % 10);
        magnitude /= 10;
    }
    const auto leading = static_cast<std::int64_t>(magnitude);
    return n < 0 ? sum - leading : sum + leading;
}

/// Returns the given integers sorted in ascending order according to the sum
/// of their digits.
///
/// The leading digit of a negative number carries the minus sign: the digits
/// of -12 are -1 and 2, so their sum is 1.
///
/// Note: if several items have the same sum of digits, they are ordered by
/// their index in the original vector.
///
/// For example:
///   order_by_points({1, 11, -1, -11, -12})  // returns {-1, -11, 1, -12, 11}
///   order_by_points({})                     // returns {}
std::vector<std::int64_t> order_by_points(std::vector<std::int64_t> nums) {
    std::ranges::stable_sort(nums, std::ranges::less{}, signed_digit_sum);
    return nums;
}
