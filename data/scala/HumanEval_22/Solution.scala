object Solution {

  /** Filters the given list of arbitrary values, keeping only the integers, in their original order.
    *
    * The integers in the list are `Long` values. Values of any other type (`Double`, `Boolean`,
    * `String`, nested collections, `None`, ...) are dropped, and nested collections are not searched.
    *
    * {{{
    * >>> filterIntegers(List("a", 3.14, 5L))
    * List(5L)
    * >>> filterIntegers(List(1L, 2L, 3L, "abc", Map(), List()))
    * List(1L, 2L, 3L)
    * }}}
    */
  def filterIntegers(values: List[Any]): List[Long] =
    values.collect { case n: Long => n }
}
