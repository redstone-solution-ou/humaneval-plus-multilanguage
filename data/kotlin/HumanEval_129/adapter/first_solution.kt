/**
 * Finds the minimum path of length [k] in a square grid.
 *
 * The [grid] has N rows and N columns (N >= 2), and each cell contains a value.
 * Every integer in the range 1..N * N (inclusive) appears exactly once on the
 * cells of the grid. [k] is a positive integer.
 *
 * You can start from any cell, and in each step you can move to any of the
 * neighbor cells: the cells that share an edge with the current cell.
 * You CANNOT go off the grid.
 *
 * Please note that a path of length k means visiting exactly k cells (not
 * necessarily distinct).
 *
 * A path A (of length k) is considered less than a path B (of length k) if,
 * after making the ordered lists of the values on the cells that A and B go
 * through (let's call them lstA and lstB), lstA is lexicographically less than
 * lstB. In other words, there exists an index i (0 <= i < k) such that
 * lstA[i] < lstB[i], and for any j (0 <= j < i) we have lstA[j] == lstB[j].
 *
 * It is guaranteed that the answer is unique.
 *
 * Examples:
 *
 * ```
 * minPath(listOf(listOf(1L, 2L, 3L), listOf(4L, 5L, 6L), listOf(7L, 8L, 9L)), 3L) == listOf(1L, 2L, 1L)
 * minPath(listOf(listOf(5L, 9L, 3L), listOf(4L, 1L, 6L), listOf(7L, 8L, 2L)), 1L) == listOf(1L)
 * ```
 *
 * @return the ordered list of the values on the cells that the minimum path goes through.
 */
fun minPath(grid: List<List<Long>>, k: Long): List<Long> {
    // The best path starts at 1 and alternates between 1 and its smallest neighbor.
    val row = grid.indexOfFirst { 1L in it }
    val col = grid[row].indexOf(1L)
    val smallestNeighbor = listOf(row - 1 to col, row + 1 to col, row to col - 1, row to col + 1)
        .mapNotNull { (r, c) -> grid.getOrNull(r)?.getOrNull(c) }
        .min()
    return List(k.toInt()) { i -> if (i % 2 == 0) 1L else smallestNeighbor }
}
