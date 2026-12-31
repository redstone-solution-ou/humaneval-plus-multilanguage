object Solution {

  /** Returns whether the given numbers are sorted in ascending order.
    *
    * If the list has more than one duplicate of the same number (that is, if a
    * number occurs more than twice), returns `false`. Assume that there are no
    * negative numbers and only integers.
    *
    * Examples:
    * {{{
    * isSorted(List(5L)) // true
    * isSorted(List(1L, 2L, 3L, 4L, 5L)) // true
    * isSorted(List(1L, 3L, 2L, 4L, 5L)) // false
    * isSorted(List(1L, 2L, 3L, 4L, 5L, 6L)) // true
    * isSorted(List(1L, 2L, 3L, 4L, 5L, 6L, 7L)) // true
    * isSorted(List(1L, 3L, 2L, 4L, 5L, 6L, 7L)) // false
    * isSorted(List(1L, 2L, 2L, 3L, 3L, 4L)) // true
    * isSorted(List(1L, 2L, 2L, 2L, 3L, 4L)) // false
    * }}}
    */
  def isSorted(lst: List[Long]): Boolean = {
    val ascending = lst.zip(lst.drop(1)).forall { case (a, b) => a <= b }
    // In an ascending list, equal numbers are adjacent, so a number occurs
    // more than twice exactly when it equals the number two places later.
    val noTriples = lst.zip(lst.drop(2)).forall { case (a, b) => a != b }
    ascending && noTriples
  }
}
