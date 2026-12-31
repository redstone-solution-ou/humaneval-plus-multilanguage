object Solution {

  /** Determines whether it is possible to perform an exchange of elements between
    * two lists of numbers so that `lst1` becomes a list of only even numbers.
    *
    * There is no limit on the number of elements exchanged between `lst1` and `lst2`.
    *
    * It is assumed that the input lists are non-empty.
    *
    * {{{
    * exchange(List(1, 2, 3, 4), List(1, 2, 3, 4)) // "YES"
    * exchange(List(1, 2, 3, 4), List(1, 5, 3, 4)) // "NO"
    * }}}
    *
    * @param lst1 the list whose elements must all become even
    * @param lst2 the list to exchange elements with
    * @return `"YES"` if the exchange can make all the elements of `lst1` even,
    *         `"NO"` otherwise
    */
  def exchange(lst1: List[Long], lst2: List[Long]): String = {
    val oddsToReplace = lst1.count(_ % 2 != 0)
    val evensAvailable = lst2.count(_ % 2 == 0)
    if (evensAvailable >= oddsToReplace) "YES" else "NO"
  }
}
