object Solution {

  /** Circularly shifts the decimal digits of the non-negative integer `x` to the
    * right by `shift` positions, and returns the result as a string.
    *
    * If `shift` is greater than the number of digits, returns the digits reversed.
    *
    * {{{
    * circularShift(12, 1) // "21"
    * circularShift(12, 2) // "12"
    * }}}
    */
  def circularShift(x: BigInt, shift: BigInt): String = {
    val digits = x.toString
    if (shift > digits.length) digits.reverse
    else {
      val (left, right) = digits.splitAt(digits.length - shift.toInt)
      right + left
    }
  }
}
