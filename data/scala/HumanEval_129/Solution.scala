object Solution {

  /** Finds the minimum path of length `k` in a square grid.
    *
    * The grid has N rows and N columns (N >= 2), and `k` is a positive integer. Each cell of the
    * grid contains a value, and every integer in the range [1, N * N] inclusive appears exactly
    * once on the cells of the grid.
    *
    * A path can start from any cell, and in each step it can move to any of the neighbor cells,
    * in other words, to a cell which shares an edge with the current cell. A path of length `k`
    * visits exactly `k` cells (not necessarily distinct). A path cannot go off the grid.
    *
    * A path A (of length `k`) is considered less than a path B (of length `k`) if, after making
    * the ordered lists of the values on the cells that A and B go through (call them lstA and
    * lstB), lstA is lexicographically less than lstB. In other words, there exists an index i
    * (0 <= i < k) such that lstA(i) < lstB(i), and for any j (0 <= j < i),
    * lstA(j) == lstB(j).
    *
    * It is guaranteed that the answer is unique.
    *
    * {{{
    * minPath(Seq(Seq(1L, 2L, 3L), Seq(4L, 5L, 6L), Seq(7L, 8L, 9L)), 3L) // Seq(1L, 2L, 1L)
    * minPath(Seq(Seq(5L, 9L, 3L), Seq(4L, 1L, 6L), Seq(7L, 8L, 2L)), 1L) // Seq(1L)
    * }}}
    *
    * @param grid the square grid of values
    * @param k the number of cells that the path visits
    * @return the ordered values on the cells that the minimum path goes through
    */
  def minPath(grid: Seq[Seq[Long]], k: Long): Seq[Long] = {
    val row = grid.indexWhere(_.contains(1L))
    val col = grid(row).indexOf(1L)
    val smallestNeighbor = neighbors(grid, row, col).min
    // The minimum path starts at 1 and alternates between 1 and its smallest neighbor.
    Vector.tabulate(k.toInt)(i => if (i % 2 == 0) 1L else smallestNeighbor)
  }

  private def neighbors(grid: Seq[Seq[Long]], row: Int, col: Int): Seq[Long] =
    for {
      (dr, dc) <- Seq((-1, 0), (1, 0), (0, -1), (0, 1))
      r = row + dr
      c = col + dc
      if grid.indices.contains(r) && grid(r).indices.contains(c)
    } yield grid(r)(c)
}
