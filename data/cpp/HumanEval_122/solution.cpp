#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Given a non-empty vector of integers `arr` and an integer `k`, returns the
/// sum of the elements with at most two digits from the first `k` elements of
/// `arr`. The sign of a negative number does not count as a digit.
///
/// Example:
///
///     add_elements({111, 21, 3, 4000, 5, 6, 7, 8, 9}, 4) == 24  // sum of 21 + 3
///
/// Constraints:
///     1. 1 <= arr.size() <= 100
///     2. 1 <= k <= arr.size()
std::int64_t add_elements(const std::vector<std::int64_t>& arr, std::int64_t k) {
    std::int64_t sum = 0;
    for (std::size_t i = 0; i < arr.size() && static_cast<std::int64_t>(i) < k; ++i) {
        if (arr[i] >= -99 && arr[i] <= 99) {
            sum += arr[i];
        }
    }
    return sum;
}
