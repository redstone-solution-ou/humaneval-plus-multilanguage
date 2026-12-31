object Solution {

  private val names: Vector[String] =
    Vector("One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine")

  /** Given a list of integers, sorts the integers that are between 1 and 9 inclusive,
    * reverses the resulting list, and then replaces each digit by its corresponding name from
    * "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
    *
    * For example:
    * {{{
    * arr = List(2, 1, 1, 4, 5, 8, 2, 3)
    *   -> sort arr    -> List(1, 1, 2, 2, 3, 4, 5, 8)
    *   -> reverse arr -> List(8, 5, 4, 3, 2, 2, 1, 1)
    *
    * byLength(List(2L, 1L, 1L, 4L, 5L, 8L, 2L, 3L))
    * // List("Eight", "Five", "Four", "Three", "Two", "Two", "One", "One")
    * }}}
    *
    * If the list is empty, returns an empty list:
    * {{{
    * byLength(List())
    * // List()
    * }}}
    *
    * If the list has any strange number, ignores it:
    * {{{
    * arr = List(1, -1, 55)
    *   -> sort arr    -> List(-1, 1, 55)
    *   -> reverse arr -> List(55, 1, -1)
    *
    * byLength(List(1L, -1L, 55L))
    * // List("One")
    * }}}
    */
  def byLength(arr: List[Long]): List[String] =
    arr
      .filter(n => n >= 1L && n <= 9L)
      .sorted
      .reverse
      .map(n => names((n - 1L).toInt))
}
