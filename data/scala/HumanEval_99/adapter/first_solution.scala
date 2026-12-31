object Solution {

  /** Returns the integer closest to the number that the string `value` represents.
    *
    * If the number is equidistant from two integers, it is rounded away from zero.
    *
    * The number is read as a `Double`, and the result is the integer closest to that
    * double. The result is a `BigInt`, because it can be outside the range of `Long`.
    *
    * Examples:
    * {{{
    * closestInteger("10")   // 10
    * closestInteger("15.3") // 15
    * }}}
    *
    * Note: rounding away from zero means that if the given number is equidistant from
    * two integers, the one to return is the one that is the farthest from zero. For
    * example, `closestInteger("14.5")` should return `15` and `closestInteger("-14.5")`
    * should return `-15`.
    *
    * @param value a string that represents a finite number
    * @return the closest integer, with ties rounded away from zero
    */
  def closestInteger(value: String): BigInt =
    // BigDecimal.exact keeps the exact binary value of the double.
    // HALF_UP rounds ties away from zero, for negative numbers too.
    BigDecimal
      .exact(value.toDouble)
      .setScale(0, BigDecimal.RoundingMode.HALF_UP)
      .toBigInt
}
