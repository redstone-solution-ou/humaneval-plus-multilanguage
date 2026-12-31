object Solution {

  /** Returns the median of the elements of the non-empty list `xs`.
    *
    * The elements can be in any order. When the list has an even number of
    * elements, the median is the mean of the two middle elements.
    *
    * {{{
    * median(List(3.0, 1.0, 2.0, 4.0, 5.0)) // 3.0
    * median(List(-10.0, 4.0, 6.0, 1000.0, 10.0, 20.0)) // 8.0
    * }}}
    */
  def median(xs: List[Double]): Double = {
    val sorted = xs.sorted(using Ordering.Double.TotalOrdering).toVector
    val mid = sorted.length / 2
    if (sorted.length % 2 == 1) sorted(mid)
    else (sorted(mid - 1) + sorted(mid)) / 2.0
  }
}
