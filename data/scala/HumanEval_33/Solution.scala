object Solution {

  /** Returns a list `r` of the same length as `l` such that `r` is identical to `l`
    * at the indices that are not divisible by three, while its values at the indices
    * that are divisible by three are equal to the values of `l` at those indices,
    * but sorted in ascending order. Indices start at 0.
    *
    * {{{
    * sortThird(List(1L, 2L, 3L))
    * // List(1L, 2L, 3L)
    * sortThird(List(5L, 6L, 3L, 4L, 8L, 9L, 2L))
    * // List(2L, 6L, 3L, 4L, 8L, 9L, 5L)
    * }}}
    */
  def sortThird(l: List[Long]): List[Long] = {
    val indexed = l.zipWithIndex
    val thirds = indexed.collect { case (x, i) if i % 3 == 0 => x }.sorted.iterator
    indexed.map { case (x, i) => if (i % 3 == 0) thirds.next() else x }
  }
}
