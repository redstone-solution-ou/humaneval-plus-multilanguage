#include <algorithm>
#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Given a non-empty vector of integers `nums`, returns the minimum sum of any
/// non-empty contiguous sub-array of `nums`.
///
/// Examples:
///   min_sub_array_sum({2, 3, 4, 1, 2, 4}) == 1
///   min_sub_array_sum({-1, -2, -3}) == -6
std::int64_t min_sub_array_sum(const std::vector<std::int64_t>& nums) {
    if (nums.empty()) {
        throw std::invalid_argument("nums must not be empty");
    }
    std::int64_t current = nums.front();
    std::int64_t best = current;
    for (std::size_t i = 1; i < nums.size(); ++i) {
        // Extend the previous sub-array only when its sum is negative.
        current = std::min<std::int64_t>(current, 0) + nums[i];
        best = std::min(best, current);
    }
    return best;
}
