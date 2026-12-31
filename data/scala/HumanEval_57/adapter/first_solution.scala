object Solution {

  /** Returns `true` if the elements of the list are monotonically increasing or decreasing.
    *
    * Equal neighbouring elements are allowed in both directions.
    *
    * {{{
    * monotonic(List(1L, 2L, 4L, 20L))  // true
    * monotonic(List(1L, 20L, 4L, 10L)) // false
    * monotonic(List(4L, 1L, 0L, -10L)) // true
    * }}}
    */
  def monotonic(xs: List[Long]): Boolean = {
    val pairs = xs.zip(xs.drop(1))
    pairs.forall((a, b) => a <= b) || pairs.forall((a, b) => a >= b)
  }
}
