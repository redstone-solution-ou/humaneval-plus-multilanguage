object Solution {

  /** Returns the 2nd smallest distinct element of a list of integers.
    *
    * Returns `None` if there is no such element.
    *
    * {{{
    * nextSmallest(List(1, 2, 3, 4, 5)) == Some(2)
    * nextSmallest(List(5, 1, 4, 3, 2)) == Some(2)
    * nextSmallest(List()) == None
    * nextSmallest(List(1, 1)) == None
    * }}}
    */
  def nextSmallest(lst: List[Long]): Option[Long] =
    lst.distinct.sorted.drop(1).headOption
}
