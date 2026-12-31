object Solution {

  /** Returns a sorted copy of the given list of non-negative integers.
    *
    * The list is sorted in ascending order if the sum of its first and last
    * elements is odd, and in descending order if that sum is even.
    *
    * Note: the given list must not be changed.
    *
    * Examples:
    * {{{
    * sortArray(List()) == List()
    * sortArray(List(5L)) == List(5L)
    * sortArray(List(2L, 4L, 3L, 0L, 1L, 5L)) == List(0L, 1L, 2L, 3L, 4L, 5L)
    * sortArray(List(2L, 4L, 3L, 0L, 1L, 5L, 6L)) == List(6L, 5L, 4L, 3L, 2L, 1L, 0L)
    * }}}
    */
  def sortArray(array: List[Long]): List[Long] =
    if (array.isEmpty) Nil
    // An overflow of the sum keeps its parity, so the test is safe for all values.
    else if ((array.head + array.last) % 2 == 0) array.sorted(Ordering[Long].reverse)
    else array.sorted
}
