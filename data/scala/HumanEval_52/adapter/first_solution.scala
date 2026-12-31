object Solution {

  /** Returns `true` if all numbers in the list `numbers` are below `threshold`.
    *
    * {{{
    * scala> belowThreshold(List(1, 2, 4, 10), 100)
    * true
    * scala> belowThreshold(List(1, 20, 4, 10), 5)
    * false
    * }}}
    */
  def belowThreshold(numbers: List[Double], threshold: Double): Boolean =
    numbers.forall(_ < threshold)
}
