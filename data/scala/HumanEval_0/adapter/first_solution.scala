object Solution {

  /** Checks whether any two numbers in the given list are closer to each other
    * than the given threshold.
    *
    * {{{
    * hasCloseElements(List(1.0, 2.0, 3.0), 0.5)
    * // false
    * hasCloseElements(List(1.0, 2.8, 3.0, 4.0, 5.0, 2.0), 0.3)
    * // true
    * }}}
    */
  def hasCloseElements(numbers: List[Double], threshold: Double): Boolean =
    numbers.tails.exists {
      case x :: rest => rest.exists(y => math.abs(x - y) < threshold)
      case Nil       => false
    }
}
