#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Given a vector `arr` of integers, returns the minimum number of elements
/// that need to be changed to make the vector palindromic. A palindromic vector
/// is one that reads the same backwards and forwards. In one change, you can
/// change one element to any other element.
///
/// Examples:
///   smallest_change({1, 2, 3, 5, 4, 7, 9, 6}) == 4
///   smallest_change({1, 2, 3, 4, 3, 2, 2}) == 1
///   smallest_change({1, 2, 3, 2, 1}) == 0
std::int64_t smallest_change(const std::vector<std::int64_t>& arr) {
    std::int64_t changes = 0;
    const std::size_t n = arr.size();
    for (std::size_t i = 0; i < n / 2; ++i) {
        if (arr[i] != arr[n - 1 - i]) {
            ++changes;
        }
    }
    return changes;
}
