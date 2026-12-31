object Solution {

  /** Checks whether three side lengths form a right-angled triangle.
    *
    * A right-angled triangle is a triangle in which one angle is a right angle,
    * that is, 90 degrees. The sides can be given in any order, so any of the
    * three can be the hypotenuse. The check is exact: no tolerance is applied.
    *
    * {{{
    * rightAngleTriangle(3, 4, 5) // true
    * rightAngleTriangle(1, 2, 3) // false
    * }}}
    *
    * @param a the length of the first side
    * @param b the length of the second side
    * @param c the length of the third side
    * @return `true` if the three sides form a right-angled triangle, `false` otherwise
    */
  def rightAngleTriangle(a: Double, b: Double, c: Double): Boolean =
    a * a + b * b == c * c ||
      a * a + c * c == b * b ||
      b * b + c * c == a * a
}
