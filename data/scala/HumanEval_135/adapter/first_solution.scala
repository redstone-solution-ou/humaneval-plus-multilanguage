object Solution {

  /** Returns the largest index of an element which is not greater than or equal
    * to the element immediately preceding it. If no such element exists,
    * returns -1. The given list will not contain duplicate values.
    *
    * Examples:
    * {{{
    * canArrange(List(1.0, 2.0, 4.0, 3.0, 5.0)) == 3L
    * canArrange(List(1.0, 2.0, 3.0)) == -1L
    * }}}
    */
  def canArrange(arr: List[Double]): Long = {
    val pairIndex = arr.zip(arr.drop(1)).lastIndexWhere { case (prev, cur) => !(cur >= prev) }
    if (pairIndex < 0) -1L else pairIndex + 1L
  }
}
