/// You are given a rectangular grid of wells. Each row represents a single well,
/// and each `1` in a row represents a single unit of water.
///
/// Each well has a corresponding bucket that can be used to extract water from it,
/// and all buckets have the same capacity.
///
/// Your task is to use the buckets to empty the wells.
/// Return the number of times you need to lower the buckets.
///
/// # Examples
///
/// ```
/// let grid = vec![vec![0, 0, 1, 0], vec![0, 1, 0, 0], vec![1, 1, 1, 1]];
/// assert_eq!(max_fill(&grid, 1), 6);
///
/// let grid = vec![vec![0, 0, 1, 1], vec![0, 0, 0, 0], vec![1, 1, 1, 1], vec![0, 1, 1, 1]];
/// assert_eq!(max_fill(&grid, 2), 5);
///
/// let grid = vec![vec![0, 0, 0], vec![0, 0, 0]];
/// assert_eq!(max_fill(&grid, 5), 0);
/// ```
///
/// # Constraints
///
/// * all wells have the same length
/// * `1 <= grid.len() <= 100`
/// * `1 <= grid[i].len() <= 100`
/// * `grid[i][j]` is `0` or `1`
/// * `1 <= capacity <= 10`
pub fn max_fill(grid: &[Vec<i64>], capacity: i64) -> i64 {
    grid.iter()
        .map(|well| {
            let water: i64 = well.iter().sum();
            (water + capacity - 1) / capacity
        })
        .sum()
}
