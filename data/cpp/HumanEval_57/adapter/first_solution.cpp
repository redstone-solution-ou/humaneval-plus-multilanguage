#include <algorithm>
#include <cstdint>
#include <functional>
#include <stdexcept>
#include <vector>

/// Returns true if the elements of the vector are monotonically increasing or
/// monotonically decreasing. Equal neighbouring elements are allowed in both
/// directions, and an empty vector is monotonic.
///
/// Examples:
///   monotonic({1, 2, 4, 20})   // returns true
///   monotonic({1, 20, 4, 10})  // returns false
///   monotonic({4, 1, 0, -10})  // returns true
bool monotonic(const std::vector<std::int64_t>& l) {
    return std::is_sorted(l.begin(), l.end()) ||
           std::is_sorted(l.begin(), l.end(), std::greater<>());
}
