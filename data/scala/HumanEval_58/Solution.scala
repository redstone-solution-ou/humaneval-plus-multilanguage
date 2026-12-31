object Solution {

  /** Returns the sorted, distinct elements that occur in both lists.
    *
    * {{{
    * common(List(1, 4, 3, 34, 653, 2, 5), List(5, 7, 1, 5, 9, 653, 121)) // List(1, 5, 653)
    * common(List(5, 3, 2, 8), List(3, 2)) // List(2, 3)
    * }}}
    */
  def common(l1: List[Long], l2: List[Long]): List[Long] =
    l1.toSet.intersect(l2.toSet).toList.sorted
}
