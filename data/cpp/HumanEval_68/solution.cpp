#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <vector>

/// Given a vector representing a branch of a tree that has non-negative integer
/// nodes, your task is to pluck one of the nodes and return it.
/// The plucked node should be the node with the smallest even value.
/// If multiple nodes with the same smallest even value are found, return the
/// node that has the smallest index.
///
/// The plucked node should be returned in a vector, {smallest_value, its index}.
/// Indices are 0-based. If there are no even values or the given vector is
/// empty, return an empty vector.
///
/// Example 1:
///     pluck({4, 2, 3]) returns {2, 1}
///     Explanation: 2 has the smallest even value, and 2 has the smallest index.
///
/// Example 2:
///     pluck({1, 2, 3}) returns {2, 1}
///     Explanation: 2 has the smallest even value, and 2 has the smallest index.
///
/// Example 3:
///     pluck({}) returns {}
///
/// Example 4:
///     pluck({5, 0, 3, 0, 4, 2}) returns {0, 1}
///     Explanation: 0 is the smallest value, but there are two zeros,
///                  so we will choose the first zero, which has the smallest index.
///
/// Constraints:
///     * 0 <= arr.size() <= 10000
///     * 0 <= arr[i]
std::vector<std::int64_t> pluck(const std::vector<std::int64_t>& arr) {
    std::vector<std::int64_t> result;
    for (std::size_t i = 0; i < arr.size(); ++i) {
        if (arr[i] % 2 == 0 && (result.empty() || arr[i] < result[0])) {
            result = {arr[i], static_cast<std::int64_t>(i)};
        }
    }
    return result;
}
