#include <cstdint>
#include <stdexcept>
#include <vector>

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
    throw std::logic_error("not implemented");
}
