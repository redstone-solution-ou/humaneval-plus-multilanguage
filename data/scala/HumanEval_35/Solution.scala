object Solution {

  /** Returns the maximum element of the list.
    *
    * {{{
    * >>> maxElement(List(1.0, 2.0, 3.0))
    * 3.0
    * >>> maxElement(List(5.0, 3.0, -5.0, 2.0, -3.0, 3.0, 9.0, 0.0, 123.0, 1.0, -10.0))
    * 123.0
    * }}}
    */
  def maxElement(l: List[Double]): Double =
    l.max(using Ordering.Double.TotalOrdering)
}
