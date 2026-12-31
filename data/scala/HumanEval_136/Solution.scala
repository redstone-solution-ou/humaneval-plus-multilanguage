object Solution {

  /** Finds the largest negative integer and the smallest positive integer in a list.
    *
    * Returns a pair `(a, b)`, where `a` is the largest of the negative integers and `b` is
    * the smallest of the positive integers in `numbers`. If there are no negative or no
    * positive integers, the corresponding element is `None`.
    *
    * Examples:
    * {{{
    * largestSmallestIntegers(List(2L, 4L, 1L, 3L, 5L, 7L)) == (None, Some(1L))
    * largestSmallestIntegers(List()) == (None, None)
    * largestSmallestIntegers(List(0L)) == (None, None)
    * }}}
    */
  def largestSmallestIntegers(numbers: List[Long]): (Option[Long], Option[Long]) =
    (numbers.filter(_ < 0L).maxOption, numbers.filter(_ > 0L).minOption)
}
