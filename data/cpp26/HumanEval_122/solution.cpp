#include <algorithm>
#include <cstdint>
#include <functional>
#include <ranges>
#include <stdexcept>
#include <vector>

/// Given a non-empty vector of integers `arr` and an integer `k`, returns
/// the sum of the elements with at most two digits from the first `k`
/// elements of `arr`. The sign of a number does not count as a digit.
///
/// Example:
///
///     add_elements({111, 21, 3, 4000, 5, 6, 7, 8, 9}, 4) == 24  // sum of 21 + 3
///
/// Constraints:
///     1. 1 <= arr.size() <= 100
///     2. 1 <= k <= arr.size()
std::int64_t add_elements(const std::vector<std::int64_t>& arr, std::int64_t k) {
    auto selected = arr
        | std::views::take(k)
        | std::views::filter([](std::int64_t x) { return -99 <= x && x <= 99; });
    return std::ranges::fold_left(selected, std::int64_t{0}, std::plus<>{});
}
