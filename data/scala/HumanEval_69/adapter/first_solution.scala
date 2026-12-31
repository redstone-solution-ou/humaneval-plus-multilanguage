object Solution {

  /** Returns the greatest integer in `lst` that is greater than zero and whose
    * frequency is greater than or equal to its own value.
    *
    * The frequency of an integer is the number of times it appears in the list.
    * If no such value exists, returns -1.
    *
    * {{{
    * search(List(4L, 1L, 2L, 2L, 3L, 1L)) == 2L
    * search(List(1L, 2L, 2L, 3L, 3L, 3L, 4L, 4L, 4L)) == 3L
    * search(List(5L, 5L, 4L, 4L, 4L)) == -1L
    * }}}
    *
    * @param lst a non-empty list of positive integers
    * @return the greatest such integer, or -1 if there is none
    */
  def search(lst: List[Long]): Long = {
    val frequencies: Map[Long, Long] =
      lst.groupMapReduce(identity)(_ => 1L)(_ + _)
    frequencies.iterator
      .collect { case (n, count) if n > 0L && count >= n => n }
      .maxOption
      .getOrElse(-1L)
  }
}
