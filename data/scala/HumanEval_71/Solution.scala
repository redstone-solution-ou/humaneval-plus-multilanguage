object Solution {

  /** Computes the area of a triangle from the lengths of its three sides.
    *
    * Three sides make a valid triangle when the sum of any two sides is
    * greater than the third side.
    *
    * {{{
    * triangleArea(3.0, 4.0, 5.0) == 6.0
    * triangleArea(1.0, 2.0, 10.0) == -1.0
    * }}}
    *
    * @param a the length of the first side
    * @param b the length of the second side
    * @param c the length of the third side
    * @return the area rounded to 2 decimal places if the three sides form a
    *         valid triangle, `-1.0` otherwise
    */
  def triangleArea(a: Double, b: Double, c: Double): Double =
    if (a + b <= c || a + c <= b || b + c <= a) -1.0
    else {
      val s = (a + b + c) / 2
      roundTo2(math.sqrt(s * (s - a) * (s - b) * (s - c)))
    }

  /** Rounds the exact binary value of `x` to 2 decimal places. */
  private def roundTo2(x: Double): Double =
    new java.math.BigDecimal(x)
      .setScale(2, java.math.RoundingMode.HALF_EVEN)
      .doubleValue
}
