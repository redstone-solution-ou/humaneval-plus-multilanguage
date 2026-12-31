object Solution {

  /** Given a non-empty list of integers `lst`, returns the sum of the even
    * elements that are at odd indices (indices start at 0).
    *
    * Examples:
    * {{{
    * add(List(4L, 2L, 6L, 7L)) // 2L
    * }}}
    */
  def add(lst: List[Long]): Long =
    lst.zipWithIndex.collect {
      case (x, i) if i % 2 == 1 && x % 2 == 0 => x
    }.sum
}
