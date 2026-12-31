object Solution {

  /** Returns the integer closest to the number that the string `value` represents.
    *
    * If the number is equidistant from two integers, it is rounded away from zero.
    *
    * The number is read exactly, as a decimal, with no rounding to a `Double`.
    * The result is a `BigInt`, because it can be outside the range of `Long`.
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
    // java.math.BigDecimal reads the decimal text exactly, with no loss of digits.
    // HALF_UP rounds ties away from zero, for negative numbers too.
    BigInt(new java.math.BigDecimal(value.trim).setScale(0, java.math.RoundingMode.HALF_UP).toBigInteger)
}
