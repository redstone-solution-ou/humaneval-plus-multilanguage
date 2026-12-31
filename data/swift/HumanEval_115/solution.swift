import Foundation

/// You are given a rectangular grid of wells. Each row represents a single well,
/// and each `1` in a row represents a single unit of water.
/// Each well has a corresponding bucket that can be used to extract water from it,
/// and all buckets have the same capacity.
/// Your task is to use the buckets to empty the wells.
///
/// Example 1:
///
///     maxFill([[0, 0, 1, 0], [0, 1, 0, 0], [1, 1, 1, 1]], capacity: 1) // 6
///
/// Example 2:
///
///     maxFill([[0, 0, 1, 1], [0, 0, 0, 0], [1, 1, 1, 1], [0, 1, 1, 1]], capacity: 2) // 5
///
/// Example 3:
///
///     maxFill([[0, 0, 0], [0, 0, 0]], capacity: 5) // 0
///
/// Constraints:
/// - All wells have the same length.
/// - `1 <= grid.count <= 100`
/// - `1 <= grid[i].count <= 100`
/// - `grid[i][j]` is `0` or `1`.
/// - `1 <= capacity <= 10`
///
/// - Parameters:
///   - grid: The wells, one per row.
///   - capacity: The capacity of each bucket.
/// - Returns: The number of times you need to lower the buckets.
func maxFill(_ grid: [[Int]], capacity: Int) -> Int {
    var total = 0
    for well in grid {
        let water = well.reduce(0, +)
        total += (water + capacity - 1) / capacity
    }
    return total
}
