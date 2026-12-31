object Solution {

  /** Given a list representing a branch of a tree that has non-negative integer
    * nodes, your task is to pluck one of the nodes and return it.
    *
    * The plucked node should be the node with the smallest even value. If
    * multiple nodes with the same smallest even value are found, return the node
    * that has the smallest index.
    *
    * The plucked node should be returned in a list, `List(smallestValue, itsIndex)`,
    * where the index is 0-based. If there are no even values or the given list is
    * empty, return `List()`.
    *
    * Example 1:
    * {{{
    * pluck(List(4L, 2L, 3L)) // List(2L, 1L)
    * }}}
    * Explanation: 2 has the smallest even value, and 2 has the smallest index.
    *
    * Example 2:
    * {{{
    * pluck(List(1L, 2L, 3L)) // List(2L, 1L)
    * }}}
    * Explanation: 2 has the smallest even value, and 2 has the smallest index.
    *
    * Example 3:
    * {{{
    * pluck(List()) // List()
    * }}}
    *
    * Example 4:
    * {{{
    * pluck(List(5L, 0L, 3L, 0L, 4L, 2L)) // List(0L, 1L)
    * }}}
    * Explanation: 0 is the smallest value, but there are two zeros, so we will
    * choose the first zero, which has the smallest index.
    *
    * Constraints:
    *   - 0 <= nodes.length <= 10000
    *   - 0 <= each node value
    */
  def pluck(nodes: List[Long]): List[Long] = {
    // Tuples are ordered by value first, then by index.
    val smallestEven = nodes.zipWithIndex.filter((value, _) => value % 2 == 0).minOption
    smallestEven match {
      case Some((value, index)) => List(value, index.toLong)
      case None                 => Nil
    }
  }
}
