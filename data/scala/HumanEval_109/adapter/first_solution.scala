object Solution {

  /** Determines whether a sequence can be sorted in non-decreasing order using only right shifts.
    *
    * The sequence `arr` holds N integers in arbitrary order. The only allowed operation is the
    * right shift, which may be performed any number of times (including zero).
    *
    * One right shift moves every element by one position to the right; the last element moves to
    * the starting position, i.e. index 0.
    *
    * Note: the elements of `arr` are guaranteed to be unique.
    *
    * Examples:
    * {{{
    * moveOneBall(Seq(3L, 4L, 5L, 1L, 2L)) // true
    * // Two right shifts put the sequence in non-decreasing order.
    *
    * moveOneBall(Seq(3L, 5L, 4L, 1L, 2L)) // false
    * // No number of right shifts puts the sequence in non-decreasing order.
    * }}}
    *
    * @param arr the integers to check
    * @return `true` if the sorted sequence can be obtained by right shifts, `false` otherwise;
    *         `true` if `arr` is empty
    */
  def moveOneBall(arr: Seq[Long]): Boolean =
    if (arr.isEmpty) true
    else {
      // A rotation of a sorted sequence has at most one descent, counted cyclically.
      val next = arr.tail :+ arr.head
      arr.zip(next).count { case (a, b) => a > b } <= 1
    }
}
