object Solution {

  /** You are given a rectangular grid of wells. Each row represents a single well,
    * and each 1 in a row represents a single unit of water.
    * Each well has a corresponding bucket that can be used to extract water from it,
    * and all buckets have the same capacity.
    * Your task is to use the buckets to empty the wells.
    * Return the number of times you need to lower the buckets.
    *
    * Example 1:
    * {{{
    * maxFill(List(List(0L, 0L, 1L, 0L), List(0L, 1L, 0L, 0L), List(1L, 1L, 1L, 1L)), 1L) // 6L
    * }}}
    *
    * Example 2:
    * {{{
    * maxFill(List(List(0L, 0L, 1L, 1L), List(0L, 0L, 0L, 0L), List(1L, 1L, 1L, 1L), List(0L, 1L, 1L, 1L)), 2L) // 5L
    * }}}
    *
    * Example 3:
    * {{{
    * maxFill(List(List(0L, 0L, 0L), List(0L, 0L, 0L)), 5L) // 0L
    * }}}
    *
    * Constraints:
    *   - all wells have the same length
    *   - 1 <= grid.length <= 100
    *   - 1 <= grid(i).length <= 100
    *   - grid(i)(j) is 0 or 1
    *   - 1 <= capacity <= 10
    *
    * @param grid the wells, one per row
    * @param capacity the capacity of every bucket
    * @return the total number of times the buckets are lowered
    */
  def maxFill(grid: List[List[Long]], capacity: Long): Long =
    grid.map(well => (well.sum + capacity - 1) / capacity).sum
}
