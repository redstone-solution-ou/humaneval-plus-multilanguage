#include <cstdint>
#include <stdexcept>
#include <vector>

/// You are given a rectangular grid of wells. Each row represents a single well,
/// and each 1 in a row represents a single unit of water.
/// Each well has a corresponding bucket that can be used to extract water from
/// it, and all buckets have the same capacity.
/// Your task is to use the buckets to empty the wells.
/// Return the number of times you need to lower the buckets.
///
/// Example 1:
///     max_fill({{0, 0, 1, 0}, {0, 1, 0, 0}, {1, 1, 1, 1}}, 1) returns 6
///
/// Example 2:
///     max_fill({{0, 0, 1, 1}, {0, 0, 0, 0}, {1, 1, 1, 1}, {0, 1, 1, 1}}, 2)
///     returns 5
///
/// Example 3:
///     max_fill({{0, 0, 0}, {0, 0, 0}}, 5) returns 0
///
/// Constraints:
///     * all wells have the same length
///     * 1 <= grid.size() <= 10^2
///     * 1 <= grid[i].size() <= 10^2
///     * grid[i][j] is 0 or 1
///     * 1 <= capacity <= 10
std::int64_t max_fill(const std::vector<std::vector<int>>& grid, std::int64_t capacity) {
    std::int64_t trips = 0;
    for (const auto& well : grid) {
        std::int64_t water = 0;
        for (int unit : well) {
            water += unit;
        }
        trips += (water + capacity - 1) / capacity;
    }
    return trips;
}
