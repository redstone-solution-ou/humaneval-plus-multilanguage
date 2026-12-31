object Solution {

  /** Builds a pile of `n` levels of stones, where `n` is a positive integer.
    *
    * The first level has `n` stones. The number of stones in the next level is:
    *   - the next odd number if `n` is odd.
    *   - the next even number if `n` is even.
    *
    * Returns the number of stones in each level as a list, where the element at
    * index `i` is the number of stones in level `i + 1`.
    *
    * Examples:
    * {{{
    * makeAPile(3L) // List(3L, 5L, 7L)
    * }}}
    */
  def makeAPile(n: Long): List[Long] =
    List.iterate(n, n.toInt)(_ + 2L)
}
