/// Finds the minimum path of length `k` in a square grid.
///
/// The grid has N rows and N columns (N >= 2), and `k` is positive. Every
/// integer in the range `1..=N * N` appears exactly once in the cells of the
/// grid.
///
/// A path can start from any cell, and each step moves to a neighbor cell,
/// that is, a cell that shares an edge with the current cell. A path cannot go
/// off the grid. A path of length `k` visits exactly `k` cells, which are not
/// necessarily distinct.
///
/// A path A (of length `k`) is less than a path B (of length `k`) if the list
/// of the values of the cells that A goes through, in order, is
/// lexicographically less than the same list for B. In other words, there is
/// a position at which the value of A is less than the value of B, and the
/// values of A and B are equal at all the earlier positions.
///
/// It is guaranteed that the answer is unique.
///
/// Returns the values of the cells that the minimum path goes through, in
/// order.
///
/// # Examples
///
/// ```
/// let grid = [vec![1, 2, 3], vec![4, 5, 6], vec![7, 8, 9]];
/// assert_eq!(min_path(&grid, 3), vec![1, 2, 1]);
///
/// let grid = [vec![5, 9, 3], vec![4, 1, 6], vec![7, 8, 2]];
/// assert_eq!(min_path(&grid, 1), vec![1]);
/// ```
pub fn min_path(grid: &[Vec<i64>], k: usize) -> Vec<i64> {
    // The best path starts at 1, steps to the smallest neighbor of 1, and
    // then alternates between these two cells.
    let neighbor = min_neighbor_of_one(grid);
    (0..k)
        .map(|i| if i % 2 == 0 { 1 } else { neighbor })
        .collect()
}

/// Returns the smallest value that shares an edge with the cell of value 1.
fn min_neighbor_of_one(grid: &[Vec<i64>]) -> i64 {
    let mut best = i64::MAX;
    for (r, row) in grid.iter().enumerate() {
        for (c, &value) in row.iter().enumerate() {
            if value != 1 {
                continue;
            }
            if r > 0 {
                best = best.min(grid[r - 1][c]);
            }
            if r + 1 < grid.len() {
                best = best.min(grid[r + 1][c]);
            }
            if c > 0 {
                best = best.min(row[c - 1]);
            }
            if c + 1 < row.len() {
                best = best.min(row[c + 1]);
            }
        }
    }
    best
}
