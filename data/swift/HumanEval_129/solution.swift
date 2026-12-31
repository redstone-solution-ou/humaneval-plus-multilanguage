/// Finds the minimum path of length `k` in a square grid.
///
/// The grid has N rows and N columns (N >= 2), and `k` is a positive integer.
/// Every integer in the range `1...(N * N)` appears exactly once on the cells
/// of the grid.
///
/// You can start from any cell, and in each step you can move to any of the
/// neighbor cells, that is, to a cell that shares an edge with the current cell.
/// You cannot go off the grid.
///
/// A path of length `k` visits exactly `k` cells (not necessarily distinct).
///
/// A path A (of length `k`) is less than a path B (of length `k`) if the ordered
/// list of the values on the cells of A is lexicographically less than the
/// ordered list of the values on the cells of B. In other words, there is an
/// index `i` such that `a[i] < b[i]`, and `a[j] == b[j]` for each `j < i`.
/// It is guaranteed that the answer is unique.
///
/// - Parameters:
///   - grid: The N x N grid of values.
///   - k: The number of cells that the path visits.
/// - Returns: The ordered list of the values on the cells of the minimum path.
///
/// Examples:
///
/// ```swift
/// minPath([[1, 2, 3], [4, 5, 6], [7, 8, 9]], 3) // [1, 2, 1]
/// minPath([[5, 9, 3], [4, 1, 6], [7, 8, 2]], 1) // [1]
/// ```
func minPath(_ grid: [[Int]], _ k: Int) -> [Int] {
    // The minimum path alternates between 1 and the smallest neighbor of 1.
    var smallestNeighbor = Int.max
    for (r, row) in grid.enumerated() {
        for (c, value) in row.enumerated() where value == 1 {
            for (dr, dc) in [(-1, 0), (1, 0), (0, -1), (0, 1)] {
                let nr = r + dr
                let nc = c + dc
                if grid.indices.contains(nr) && grid[nr].indices.contains(nc) {
                    smallestNeighbor = min(smallestNeighbor, grid[nr][nc])
                }
            }
        }
    }
    return (0..<k).map { $0 % 2 == 0 ? 1 : smallestNeighbor }
}
