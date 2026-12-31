object Solution {

  /** Counts the even and the odd decimal digits of an integer.
    *
    * The sign of the number is not a digit and is ignored.
    *
    * Examples:
    * {{{
    * evenOddCount(-12) // (1, 1)
    * evenOddCount(123) // (1, 2)
    * }}}
    *
    * @param num the given integer
    * @return a tuple with the number of even digits and the number of odd digits, in that order
    */
  def evenOddCount(num: BigInt): (Long, Long) = {
    val digits = num.abs.toString
    val even = digits.count(_.asDigit % 2 == 0)
    (even.toLong, (digits.length - even).toLong)
  }
}
