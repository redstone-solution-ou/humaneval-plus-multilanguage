#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Given a non-empty vector of integers, returns the sum of all of the odd
/// elements that are in even positions (positions are 0-based indices).
///
/// Examples:
///   sum_odd_at_even_positions({5, 8, 7, 1}) == 12
///   sum_odd_at_even_positions({3, 3, 3, 3, 3}) == 9
///   sum_odd_at_even_positions({30, 13, 24, 321}) == 0
std::int64_t sum_odd_at_even_positions(const std::vector<std::int64_t>& nums) {
    std::int64_t sum = 0;
    for (std::size_t i = 0; i < nums.size(); i += 2) {
        // The remainder of a negative odd number is -1, so compare with 0.
        if (nums[i] % 2 != 0) {
            sum += nums[i];
        }
    }
    return sum;
}
