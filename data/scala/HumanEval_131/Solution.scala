object Solution {

  /** Returns the product of the odd digits of a positive integer.
    *
    * Returns 0 if all the digits are even.
    *
    * For example:
    * {{{
    * digits(1)   // 1
    * digits(4)   // 0
    * digits(235) // 15
    * }}}
    *
    * @param n a positive integer
    * @return the product of the odd digits of `n`, or 0 if there are none
    */
  def digits(n: BigInt): BigInt = {
    val oddDigits = n.toString.toList.map(_.asDigit).filter(_ % 2 == 1)
    if (oddDigits.isEmpty) BigInt(0)
    else oddDigits.foldLeft(BigInt(1))((acc, d) => acc * BigInt(d))
  }
}
