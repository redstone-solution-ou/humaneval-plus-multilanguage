object Solution {

  /** Returns a list that is identical to `l` at the odd indices, while its values at the
    * even indices are the values of the even indices of `l`, but sorted in ascending order.
    * Indices start at 0.
    *
    * {{{
    * sortEven(List(1, 2, 3))    // List(1, 2, 3)
    * sortEven(List(5, 6, 3, 4)) // List(3, 6, 5, 4)
    * }}}
    */
  def sortEven(l: List[Long]): List[Long] = {
    val sortedEvens = l.zipWithIndex.collect { case (x, i) if i % 2 == 0 => x }.sorted
    l.grouped(2)
      .zip(sortedEvens)
      .flatMap { case (pair, even) => even :: pair.tail }
      .toList
  }
}
