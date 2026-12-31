object Solution {

  /** Returns the integer closest to the number that the string `value` represents.
    *
    * If the number is equidistant from two integers, it is rounded away from zero.
    *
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
    * @param value a string that represents a number
    * @return the closest integer, with ties rounded away from zero
    */
  def closestInteger(value: String): BigInt =
    ???
}
