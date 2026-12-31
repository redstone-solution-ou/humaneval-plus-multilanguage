#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Returns the largest index of an element which is not greater than or equal
/// to the element immediately preceding it. If no such element exists, returns
/// -1. The given vector will not contain duplicate values.
///
/// Examples:
///   can_arrange({1, 2, 4, 3, 5}) == 3
///   can_arrange({1, 2, 3}) == -1
std::int64_t can_arrange(const std::vector<double>& arr) {
    for (std::size_t i = arr.size(); i-- > 1;) {
        if (arr[i] < arr[i - 1]) {
            return static_cast<std::int64_t>(i);
        }
    }
    return -1;
}
