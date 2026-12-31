object Solution {

  /** From a supplied list of numbers (of length at least two), selects the two that are the closest
    * to each other and returns them in order (smaller number, larger number).
    *
    * If several pairs are equally close, the pair whose elements come first in the list is chosen
    * (compare the position of the earlier element, then the position of the later one).
    *
    * {{{
    * >>> findClosestElements(List(1.0, 2.0, 3.0, 4.0, 5.0, 2.2))
    * (2.0,2.2)
    * >>> findClosestElements(List(1.0, 2.0, 3.0, 4.0, 5.0, 2.0))
    * (2.0,2.0)
    * }}}
    */
  def findClosestElements(numbers: List[Double]): (Double, Double) =
    ???
}
