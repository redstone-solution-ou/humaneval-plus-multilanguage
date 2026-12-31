object Solution {

  /** Finds every occurrence of `x` in a two-dimensional collection of integers.
    *
    * The data is given as nested lists. It is similar to a matrix, but unlike in
    * a matrix, each row may contain a different number of columns.
    *
    * Returns the coordinates `(row, column)` of each element equal to `x`, with
    * both indices starting at 0. The coordinates are sorted by row in ascending
    * order, and coordinates within the same row are sorted by column in
    * descending order.
    *
    * Examples:
    * {{{
    * getRow(
    *   List(
    *     List(1, 2, 3, 4, 5, 6),
    *     List(1, 2, 3, 4, 1, 6),
    *     List(1, 2, 3, 4, 5, 1)
    *   ),
    *   1
    * ) == List((0, 0), (1, 4), (1, 0), (2, 5), (2, 0))
    * getRow(List(), 1) == List()
    * getRow(List(List(), List(1), List(1, 2, 3)), 3) == List((2, 2))
    * }}}
    */
  def getRow(lst: List[List[Long]], x: Long): List[(Long, Long)] =
    for {
      (row, i) <- lst.zipWithIndex
      (value, j) <- row.zipWithIndex.reverse
      if value == x
    } yield (i.toLong, j.toLong)
}
