object Solution {

  private def parseFraction(s: String): (BigInt, BigInt) = {
    val parts = s.split('/').map(p => BigInt(p.trim))
    (parts(0), parts(1))
  }

  /** Determines whether the product `x * n` of two fractions is a whole number.
    *
    * Both `x` and `n` are string representations of a fraction in the format
    * `<numerator>/<denominator>`, where both the numerator and the denominator
    * are positive whole numbers.
    *
    * You can assume that `x` and `n` are valid fractions, and that they do not
    * have zero as denominator.
    *
    * {{{
    * simplify("1/5", "5/1")   // true
    * simplify("1/6", "2/1")   // false
    * simplify("7/10", "10/2") // false
    * }}}
    *
    * @param x the first fraction
    * @param n the second fraction
    * @return `true` if `x * n` evaluates to a whole number, `false` otherwise
    */
  def simplify(x: String, n: String): Boolean = {
    val (xNum, xDen) = parseFraction(x)
    val (nNum, nDen) = parseFraction(n)
    (xNum * nNum) % (xDen * nDen) == BigInt(0)
  }
}
