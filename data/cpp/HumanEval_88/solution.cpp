#include <algorithm>
#include <cstdint>
#include <functional>
#include <stdexcept>
#include <vector>

/// Returns a sorted copy of a vector of non-negative integers.
///
/// The copy is sorted in ascending order if the sum of the first and the last
/// element of `array` is odd, and in descending order if that sum is even.
///
/// Note:
/// - The given vector is not changed.
/// - The elements can be any non-negative std::int64_t values.
///
/// Examples:
/// - sort_array({}) returns {}
/// - sort_array({5}) returns {5}
/// - sort_array({2, 4, 3, 0, 1, 5}) returns {0, 1, 2, 3, 4, 5}
/// - sort_array({2, 4, 3, 0, 1, 5, 6}) returns {6, 5, 4, 3, 2, 1, 0}
std::vector<std::int64_t> sort_array(const std::vector<std::int64_t>& array) {
    std::vector<std::int64_t> result(array);
    if (result.empty()) {
        return result;
    }
    // Compare the parities instead of adding, because the sum can overflow.
    const bool sum_is_odd = ((array.front() ^ array.back()) & 1) != 0;
    if (sum_is_odd) {
        std::sort(result.begin(), result.end());
    } else {
        std::sort(result.begin(), result.end(), std::greater<>());
    }
    return result;
}
