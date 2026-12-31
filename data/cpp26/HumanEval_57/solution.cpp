#include <algorithm>
#include <cstdint>
#include <functional>
#include <stdexcept>
#include <vector>

/// Returns true if the elements of the vector are monotonically increasing or
/// decreasing.
///
/// Examples:
///   monotonic({1, 2, 4, 20})   // true
///   monotonic({1, 20, 4, 10})  // false
///   monotonic({4, 1, 0, -10})  // true
bool monotonic(const std::vector<std::int64_t>& l) {
    return std::ranges::is_sorted(l) ||
           std::ranges::is_sorted(l, std::ranges::greater{});
}
