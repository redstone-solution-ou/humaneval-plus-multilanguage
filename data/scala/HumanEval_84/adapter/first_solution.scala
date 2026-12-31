object Solution {

  /** Given a non-negative integer `n`, returns the sum of its decimal digits, written in binary.
    *
    * Constraints: 0 ≤ n ≤ 10000.
    *
    * Examples:
    * {{{
    * solve(1000L) // the sum of the digits is 1, the result is "1"
    * solve(150L)  // the sum of the digits is 6, the result is "110"
    * solve(147L)  // the sum of the digits is 12, the result is "1100"
    * }}}
    *
    * @param n
    *   the integer whose decimal digits are summed
    * @return
    *   the binary representation of the digit sum, without a prefix or leading zeros
    */
  def solve(n: Long): String =
    n.toString.map(_.asDigit).sum.toBinaryString
}
