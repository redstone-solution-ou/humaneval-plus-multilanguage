object Solution {

  /** Inserts the number `delimiter` between every two consecutive elements of the input list `numbers`.
    *
    * {{{
    * >>> intersperse(List(), 4L)
    * List()
    * >>> intersperse(List(1L, 2L, 3L), 4L)
    * List(1, 4, 2, 4, 3)
    * }}}
    */
  def intersperse(numbers: List[Long], delimiter: Long): List[Long] =
    numbers match {
      case Nil          => Nil
      case head :: tail => head :: tail.flatMap(n => List(delimiter, n))
    }
}
