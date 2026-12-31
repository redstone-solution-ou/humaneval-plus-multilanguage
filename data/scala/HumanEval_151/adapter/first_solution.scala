object Solution {

  /** Given a list of numbers, returns the sum of squares of the numbers
    * in the list that are odd. Ignores numbers that are negative or not integers.
    *
    * The integers of the list are its `Long` elements. A `Double` element is never
    * counted as an integer, even when it has no fractional part (such as `3.0`).
    *
    * If the input list is empty, returns 0.
    *
    * {{{
    * doubleTheDifference(List(1L, 3L, 2L, 0L)) // 1 + 9 + 0 + 0 = 10L
    * doubleTheDifference(List(-1L, -2L, 0L))   // 0L
    * doubleTheDifference(List(9L, -2L))        // 81L
    * doubleTheDifference(List(0L))             // 0L
    * }}}
    */
  def doubleTheDifference(lst: List[Long | Double]): Long =
    lst.collect { case n: Long if n > 0 && n % 2 != 0 => n * n }.sum
}
