#include <algorithm>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns the rolling maximum of a sequence of integers.
///
/// Element i of the result is the largest of the elements numbers[0] through
/// numbers[i]. The result has the same size as `numbers`, and it is empty when
/// `numbers` is empty.
///
/// Example:
///   rolling_max({1, 2, 3, 2, 3, 4, 2}) returns {1, 2, 3, 3, 3, 4, 4}
std::vector<std::int64_t> rolling_max(const std::vector<std::int64_t>& numbers) {
    std::vector<std::int64_t> result;
    result.reserve(numbers.size());
    for (std::int64_t n : numbers) {
        result.push_back(result.empty() ? n : std::max(result.back(), n));
    }
    return result;
}
