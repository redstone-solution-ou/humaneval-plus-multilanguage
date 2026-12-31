object Solution {

  /** Given a positive floating point number, it can be decomposed into
    * an integer part (largest integer smaller than the given number) and decimals
    * (leftover part always smaller than 1).
    *
    * Returns the decimal part of the number.
    *
    * {{{
    * truncateNumber(3.5) // 0.5
    * }}}
    */
  def truncateNumber(number: Double): Double =
    number % 1.0
}
