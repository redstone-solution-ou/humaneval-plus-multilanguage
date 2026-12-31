object Solution {

  /** Returns the sorted unique elements of a list.
    *
    * {{{
    * >>> unique(List(5, 3, 5, 2, 3, 3, 9, 0, 123))
    * List(0, 2, 3, 5, 9, 123)
    * }}}
    */
  def unique[T: Ordering](l: List[T]): List[T] =
    l.distinct.sorted
}
