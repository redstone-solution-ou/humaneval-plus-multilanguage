object Solution {

  /** From a list of integers, removes all elements that occur more than once.
    *
    * The order of the remaining elements is the same as in the input.
    *
    * {{{
    * removeDuplicates(List(1L, 2L, 3L, 2L, 4L)) // List(1L, 3L, 4L)
    * }}}
    */
  def removeDuplicates(numbers: List[Long]): List[Long] = {
    val counts = numbers.groupMapReduce(identity)(_ => 1)(_ + _)
    numbers.filter(n => counts(n) == 1)
  }
}
