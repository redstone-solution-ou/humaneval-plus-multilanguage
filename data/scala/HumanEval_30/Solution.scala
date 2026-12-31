object Solution {

  /** Returns only the positive numbers of the list, in their original order.
    *
    * {{{
    * >>> getPositive(List(-1.0, 2.0, -4.0, 5.0, 6.0))
    * List(2.0, 5.0, 6.0)
    * >>> getPositive(List(5.0, 3.0, -5.0, 2.0, -3.0, 3.0, 9.0, 0.0, 123.0, 1.0, -10.0))
    * List(5.0, 3.0, 2.0, 3.0, 9.0, 123.0, 1.0)
    * }}}
    */
  def getPositive(numbers: List[Double]): List[Double] =
    numbers.filter(_ > 0)
}
