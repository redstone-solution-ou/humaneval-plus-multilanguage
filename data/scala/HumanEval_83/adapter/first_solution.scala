object Solution {

  /** Given a positive integer `n`, returns the count of the `n`-digit
    * positive integers that start or end with 1.
    */
  def startsOneEnds(n: Long): BigInt =
    if (n == 1L) BigInt(1)
    else BigInt(18) * BigInt(10).pow((n - 2L).toInt)
}
