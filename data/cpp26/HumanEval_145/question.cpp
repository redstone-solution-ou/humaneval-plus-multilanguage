#include <cstdint>
#include <stdexcept>
#include <vector>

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
    throw std::logic_error("not implemented");
}
