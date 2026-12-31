#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns the number of elements of `nums` that are greater than 10 and whose
/// first and last decimal digits are both odd (1, 3, 5, 7, 9).
///
/// Examples:
///   special_filter({15, -73, 14, -15}) == 1
///   special_filter({33, -2, -3, 45, 21, 109}) == 2
std::int64_t special_filter(const std::vector<std::int64_t>& nums) {
    return std::ranges::count_if(nums, [](std::int64_t n) {
        if (n <= 10 || n % 2 == 0) {
            return false;
        }
        while (n >= 10) {
            n /= 10;
        }
        return n % 2 != 0;
    });
}
