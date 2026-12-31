object Solution {

  /** Returns the number of elements of `arr` whose sum of digits is greater than 0.
    *
    * If a number is negative, then its first signed digit is negative:
    * for example, -123 has the signed digits -1, 2 and 3.
    *
    * {{{
    * countNums(List()) == 0
    * countNums(List(-1, 11, -11)) == 1
    * countNums(List(1, 1, 2)) == 3
    * }}}
    */
  def countNums(arr: List[BigInt]): Long =
    arr.count(n => signedDigitSum(n) > 0).toLong

  private def signedDigitSum(n: BigInt): Int = {
    val digits = n.abs.toString.map(_.asDigit)
    if (n < 0) digits.sum - 2 * digits.head else digits.sum
  }
}
