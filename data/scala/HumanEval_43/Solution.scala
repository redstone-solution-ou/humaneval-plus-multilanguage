import scala.annotation.tailrec

object Solution {

  /** Checks whether a list of integers contains two distinct elements that sum to zero.
    *
    * Two elements are distinct if they are at different positions in the list;
    * their values may be equal.
    *
    * {{{
    * >>> pairsSumToZero(List(1L, 3L, 5L, 0L))
    * false
    * >>> pairsSumToZero(List(1L, 3L, -2L, 1L))
    * false
    * >>> pairsSumToZero(List(1L, 2L, 3L, 7L))
    * false
    * >>> pairsSumToZero(List(2L, 4L, -5L, 3L, 5L, 7L))
    * true
    * >>> pairsSumToZero(List(1L))
    * false
    * }}}
    *
    * @param numbers the integers to search
    * @return `true` if two distinct elements of `numbers` sum to zero, `false` otherwise
    */
  def pairsSumToZero(numbers: List[Long]): Boolean =
    containsOppositePair(numbers, Set.empty)

  @tailrec
  private def containsOppositePair(remaining: List[Long], seen: Set[Long]): Boolean =
    remaining match {
      case Nil => false
      // Long.MinValue has no opposite in Long: its negation overflows to itself.
      case x :: _ if x != Long.MinValue && seen.contains(-x) => true
      case x :: rest => containsOppositePair(rest, seen + x)
    }
}
