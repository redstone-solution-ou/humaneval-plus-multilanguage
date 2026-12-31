object Solution {

  /** Returns the list with each element incremented by 1.
    *
    * {{{
    * >>> incrList(List(1L, 2L, 3L))
    * List(2L, 3L, 4L)
    * >>> incrList(List(5L, 3L, 5L, 2L, 3L, 3L, 9L, 0L, 123L))
    * List(6L, 4L, 6L, 3L, 4L, 4L, 10L, 1L, 124L)
    * }}}
    */
  def incrList[T](l: List[T])(using num: Numeric[T]): List[T] =
    l.map(x => num.plus(x, num.one))
}
