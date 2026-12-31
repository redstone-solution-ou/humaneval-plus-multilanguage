object Solution {

  /** Evaluates the polynomial with coefficients `xs` at the point `x`.
    *
    * Returns xs(0) + xs(1) * x + xs(2) * x^2 + ... + xs(n) * x^n.
    */
  def poly(xs: List[Long], x: Double): Double =
    xs.zipWithIndex.map((coeff, i) => coeff * math.pow(x, i)).sum

  /** Finds a zero of a polynomial, that is, an `x` such that `poly(xs, x)` is 0.
    *
    * Only one zero is returned, even if there are many.
    * Moreover, `xs` always has an even number of coefficients and its last
    * coefficient is non-zero, as this guarantees a solution.
    *
    * {{{
    * // f(x) = 1 + 2x
    * scala> math.round(findZero(List(1L, 2L)) * 100) / 100.0
    * -0.5
    *
    * // (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
    * scala> math.round(findZero(List(-6L, 11L, -6L, 1L)) * 100) / 100.0
    * 1.0
    * }}}
    *
    * @param xs the coefficients of the polynomial, from the lowest degree to the highest
    * @return a zero of the polynomial
    */
  def findZero(xs: List[Long]): Double = ???
}
