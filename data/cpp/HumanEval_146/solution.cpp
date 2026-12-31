#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns the number of elements of `nums` that are greater than 10 and
/// whose first and last decimal digits are both odd (1, 3, 5, 7, 9).
///
/// Examples:
///   special_filter({15, -73, 14, -15}) == 1
///   special_filter({33, -2, -3, 45, 21, 109}) == 2
std::int64_t special_filter(const std::vector<std::int64_t>& nums) {
    std::int64_t count = 0;
    for (const std::int64_t num : nums) {
        if (num <= 10 || num % 2 == 0) {
            continue;
        }
        std::int64_t first = num;
        while (first >= 10) {
            first /= 10;
        }
        if (first % 2 != 0) {
            ++count;
        }
    }
    return count;
}
