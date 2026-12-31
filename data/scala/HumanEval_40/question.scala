object Solution {

  /** Checks whether a list of integers contains three elements that sum to zero.
    *
    * The three elements must be at distinct positions in the list, but their
    * values may be equal.
    *
    * {{{
    * >>> triplesSumToZero(List(1L, 3L, 5L, 0L))
    * false
    * >>> triplesSumToZero(List(1L, 3L, -2L, 1L))
    * true
    * >>> triplesSumToZero(List(1L, 2L, 3L, 7L))
    * false
    * >>> triplesSumToZero(List(2L, 4L, -5L, 3L, 9L, 7L))
    * true
    * >>> triplesSumToZero(List(1L))
    * false
    * }}}
    *
    * @param l the list of integers
    * @return `true` if three elements at distinct positions sum to zero, `false` otherwise
    */
  def triplesSumToZero(l: List[Long]): Boolean = ???
}
