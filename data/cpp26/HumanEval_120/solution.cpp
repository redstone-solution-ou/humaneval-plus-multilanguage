#include <algorithm>
#include <cstdint>
#include <vector>

/// Given a vector `arr` of integers and an integer `k`, returns a vector of
/// length `k` with the `k` largest numbers of `arr`, sorted in ascending order.
///
/// Example 1:
///
///     maximum({-3, -4, 5}, 3) returns {-4, -3, 5}
///
/// Example 2:
///
///     maximum({4, -4, 4}, 2) returns {4, 4}
///
/// Example 3:
///
///     maximum({-3, 2, 1, 2, -1, -2, 1}, 1) returns {2}
///
/// Notes:
///   1. The size of `arr` is in the range [1, 1000].
///   2. The elements of `arr` are in the range [-1000, 1000].
///   3. 0 <= k <= arr.size()
std::vector<std::int64_t> maximum(std::vector<std::int64_t> arr, std::int64_t k)
{
    std::ranges::sort(arr);
    return std::vector<std::int64_t>(arr.end() - k, arr.end());
}
