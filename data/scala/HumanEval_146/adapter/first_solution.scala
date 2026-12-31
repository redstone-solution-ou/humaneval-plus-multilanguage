object Solution {

  /** Returns the number of elements of `nums` that are greater than 10 and
    * whose first and last digits are both odd (1, 3, 5, 7, 9).
    *
    * {{{
    * specialFilter(List(15L, -73L, 14L, -15L)) // 1
    * specialFilter(List(33L, -2L, -3L, 45L, 21L, 109L)) // 2
    * }}}
    */
  def specialFilter(nums: List[Long]): Long =
    nums.count(n => n > 10 && n % 2 != 0 && firstDigit(n) % 2 != 0).toLong

  @annotation.tailrec
  private def firstDigit(n: Long): Long =
    if (n < 10) n else firstDigit(n / 10)
}
