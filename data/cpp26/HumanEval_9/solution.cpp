#include <algorithm>
#include <cstdint>
#include <span>
#include <stdexcept>
#include <vector>

/// Returns the rolling maximum of a sequence of integers: element `i` of the
/// result is the largest value among `numbers[0]` to `numbers[i]`, inclusive.
/// The result has the same length as `numbers`, and is empty if `numbers` is
/// empty.
///
/// Example:
///   const std::vector<std::int64_t> numbers{1, 2, 3, 2, 3, 4, 2};
///   rolling_max(numbers);  // returns {1, 2, 3, 3, 3, 4, 4}
std::vector<std::int64_t> rolling_max(std::span<const std::int64_t> numbers) {
    std::vector<std::int64_t> result;
    result.reserve(numbers.size());
    for (const std::int64_t n : numbers) {
        result.push_back(result.empty() ? n : std::max(result.back(), n));
    }
    return result;
}
