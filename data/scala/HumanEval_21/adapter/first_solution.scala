object Solution {

  /** Given a list of numbers (of at least two elements), applies a linear transform to that list,
    * such that the smallest number becomes 0 and the largest becomes 1.
    *
    * {{{
    * >>> rescaleToUnit(List(1.0, 2.0, 3.0, 4.0, 5.0))
    * List(0.0, 0.25, 0.5, 0.75, 1.0)
    * }}}
    */
  def rescaleToUnit(numbers: List[Double]): List[Double] = {
    val smallest = numbers.reduceLeft((a, b) => math.min(a, b))
    val largest = numbers.reduceLeft((a, b) => math.max(a, b))
    val range = largest - smallest
    numbers.map(x => (x - smallest) / range)
  }
}
