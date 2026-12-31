object Solution {

  /** Given a non-empty list of integers `arr` and an integer `k`, returns
    * the sum of the elements with at most two digits from the first `k`
    * elements of `arr`. The sign of a negative number does not count as a digit.
    *
    * Example:
    * {{{
    * addElements(List(111L, 21L, 3L, 4000L, 5L, 6L, 7L, 8L, 9L), 4L) // 24L, the sum of 21 + 3
    * }}}
    *
    * Constraints:
    *   1. 1 <= arr.length <= 100
    *   1. 1 <= k <= arr.length
    */
  def addElements(arr: List[Long], k: Long): Long =
    arr.take(k.toInt).filter(hasAtMostTwoDigits).sum

  private def hasAtMostTwoDigits(n: Long): Boolean =
    n >= -99L && n <= 99L
}
