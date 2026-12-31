object Solution {

  /** Finds the minimum sum of any non-empty contiguous sub-array of `nums`.
    *
    * Examples:
    * {{{
    * minSubArraySum(List(2L, 3L, 4L, 1L, 2L, 4L)) == 1L
    * minSubArraySum(List(-1L, -2L, -3L)) == -6L
    * }}}
    *
    * @param nums a non-empty list of integers
    * @return the minimum sum over all non-empty contiguous sub-arrays
    */
  def minSubArraySum(nums: List[Long]): Long = {
    val (_, best) = nums.tail.foldLeft((nums.head, nums.head)) {
      case ((endingHere, bestSoFar), x) =>
        val current = math.min(x, endingHere + x)
        (current, math.min(bestSoFar, current))
    }
    best
  }
}
