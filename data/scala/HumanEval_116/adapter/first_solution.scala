object Solution {

  /** Sorts a list of integers in ascending order of the number of ones in
    * their binary representation. Integers with the same number of ones are
    * sorted by their decimal value, in ascending order.
    *
    * For a negative integer, count the ones in the binary representation of
    * its absolute value.
    *
    * {{{
    * sortArray(List(1L, 5L, 2L, 3L, 4L)) == List(1L, 2L, 4L, 3L, 5L)
    * sortArray(List(-2L, -3L, -4L, -5L, -6L)) == List(-4L, -2L, -6L, -5L, -3L)
    * sortArray(List(1L, 0L, 2L, 3L, 4L)) == List(0L, 1L, 2L, 4L, 3L)
    * }}}
    */
  def sortArray(arr: List[Long]): List[Long] =
    arr.sortBy(x => (java.lang.Long.bitCount(x.abs), x))
}
