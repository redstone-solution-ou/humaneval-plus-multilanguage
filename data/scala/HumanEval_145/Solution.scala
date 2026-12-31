object Solution {

  /** Sum of the digits of `n`; the leading digit of a negative number counts
    * as negative.
    */
  private def digitSum(n: Long): Int = {
    val digits = n.toString.stripPrefix("-").map(_.asDigit)
    if (n < 0) digits.sum - 2 * digits.head else digits.sum
  }

  /** Sorts the given list of integers in ascending order according to the sum
    * of their digits.
    *
    * Note: if there are several items with similar sum of their digits, order
    * them based on their index in the original list.
    *
    * For example:
    * {{{
    * orderByPoints(List(1L, 11L, -1L, -11L, -12L)) == List(-1L, -11L, 1L, -12L, 11L)
    * orderByPoints(List()) == List()
    * }}}
    */
  def orderByPoints(nums: List[Long]): List[Long] =
    nums.sortBy(digitSum) // sortBy is stable, so ties keep their original order
}
