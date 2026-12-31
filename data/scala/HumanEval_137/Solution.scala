object Solution {

  /** A real number: an integer, a floating-point number, or a string that represents a real number. */
  type Real = BigInt | Double | String

  private def toDouble(value: Real): Double = value match {
    case n: BigInt => n.toDouble
    case d: Double => d
    case s: String => s.replace(',', '.').toDouble
  }

  /** Compares two real numbers, each given as an integer, a double or a string,
    * and returns the larger one, unchanged and in its original type.
    * Returns `None` if the values are equal.
    *
    * The numbers are compared by their values as `Double`.
    *
    * Note: if a real number is represented as a string, the decimal separator
    * might be `.` or `,`.
    *
    * {{{
    * compareOne(BigInt(1), 2.5)   // Some(2.5)
    * compareOne(BigInt(1), "2,3") // Some("2,3")
    * compareOne("5,1", "6")       // Some("6")
    * compareOne("1", BigInt(1))   // None
    * }}}
    */
  def compareOne(a: Real, b: Real): Option[Real] = {
    val x = toDouble(a)
    val y = toDouble(b)
    if (x == y) None
    else if (x > y) Some(a)
    else Some(b)
  }
}
