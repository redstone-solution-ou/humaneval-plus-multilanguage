object Solution {

  /** Given a list of positive integers `x`, returns a sorted list of all
    * elements that do not have any even digit.
    *
    * Note: the returned list should be sorted in increasing order.
    *
    * For example:
    * {{{
    * uniqueDigits(List(15, 33, 1422, 1)) // List(1, 15, 33)
    * uniqueDigits(List(152, 323, 1422, 10)) // List()
    * }}}
    */
  def uniqueDigits(x: List[Long]): List[Long] =
    x.filter(hasOnlyOddDigits).sorted

  private def hasOnlyOddDigits(n: Long): Boolean =
    n.toString.forall(c => c.asDigit % 2 == 1)
}
