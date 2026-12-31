object Solution {

  /** Computes the Brazilian factorial of `n`, which is defined as:
    *
    * brazilianFactorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
    *
    * where n > 0.
    *
    * For example:
    * {{{
    * specialFactorial(4L) // 288
    * }}}
    *
    * @param n a positive integer
    * @return the special factorial of `n`
    */
  def specialFactorial(n: Long): BigInt = {
    var factorial = BigInt(1)
    var result = BigInt(1)
    var i = 1L
    while (i <= n) {
      factorial *= BigInt(i)
      result *= factorial
      i += 1
    }
    result
  }
}
