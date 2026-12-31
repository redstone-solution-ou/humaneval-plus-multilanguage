object Solution {

  /** Returns the even digits between `a` and `b` (both inclusive), in ascending order.
    *
    * The two bounds are positive integers and can be given in either order.
    *
    * {{{
    * generateIntegers(2L, 8L)   // List(2L, 4L, 6L, 8L)
    * generateIntegers(8L, 2L)   // List(2L, 4L, 6L, 8L)
    * generateIntegers(10L, 14L) // List()
    * }}}
    */
  def generateIntegers(a: Long, b: Long): List[Long] = {
    val lower = math.min(a, b)
    val upper = math.max(a, b)
    List(2L, 4L, 6L, 8L).filter(d => lower <= d && d <= upper)
  }
}
