object Solution {

  /** From a given list of integers, generates the list of the rolling maximum
    * elements found until the given moment in the sequence.
    *
    * {{{
    * >>> rollingMax(List(1L, 2L, 3L, 2L, 3L, 4L, 2L))
    * List(1L, 2L, 3L, 3L, 3L, 4L, 4L)
    * }}}
    */
  def rollingMax(numbers: List[Long]): List[Long] = numbers match {
    case Nil          => Nil
    case head :: tail => tail.scanLeft(head)((a, b) => math.max(a, b))
  }
}
