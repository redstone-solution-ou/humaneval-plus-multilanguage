object Solution {

  /** Given a list of integers, returns the list in strange order.
    *
    * Strange sorting starts with the minimum value, then takes the maximum
    * of the remaining integers, then the minimum of the remaining ones, and so on.
    *
    * Examples:
    * {{{
    * strangeSortList(List(1L, 2L, 3L, 4L)) == List(1L, 4L, 2L, 3L)
    * strangeSortList(List(5L, 5L, 5L, 5L)) == List(5L, 5L, 5L, 5L)
    * strangeSortList(List()) == List()
    * }}}
    */
  def strangeSortList(list: List[Long]): List[Long] = {
    val sorted = list.sorted.toVector
    val n = sorted.length
    List.tabulate(n) { i =>
      if (i % 2 == 0) sorted(i / 2) else sorted(n - 1 - i / 2)
    }
  }
}
