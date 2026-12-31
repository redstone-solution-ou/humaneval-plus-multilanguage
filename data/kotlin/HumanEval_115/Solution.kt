/**
 * You are given a rectangular grid of wells. Each row represents a single well,
 * and each 1 in a row represents a single unit of water.
 *
 * Each well has a corresponding bucket that can be used to extract water from it,
 * and all buckets have the same capacity.
 *
 * Your task is to use the buckets to empty the wells.
 *
 * Example 1:
 * ```
 * maxFill(listOf(listOf(0, 0, 1, 0), listOf(0, 1, 0, 0), listOf(1, 1, 1, 1)), 1) // 6
 * ```
 *
 * Example 2:
 * ```
 * maxFill(listOf(listOf(0, 0, 1, 1), listOf(0, 0, 0, 0), listOf(1, 1, 1, 1), listOf(0, 1, 1, 1)), 2) // 5
 * ```
 *
 * Example 3:
 * ```
 * maxFill(listOf(listOf(0, 0, 0), listOf(0, 0, 0)), 5) // 0
 * ```
 *
 * Constraints:
 * - all wells have the same length
 * - `1 <= grid.size <= 100`
 * - `1 <= grid[i].size <= 100`
 * - `grid[i][j]` is 0 or 1
 * - `1 <= capacity <= 10`
 *
 * @param grid the wells, one per row
 * @param capacity the capacity of each bucket
 * @return the number of times you need to lower the buckets
 */
fun maxFill(grid: List<List<Long>>, capacity: Long): Long {
    return grid.sumOf { well -> (well.sum() + capacity - 1) / capacity }
}
