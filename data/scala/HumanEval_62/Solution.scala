object Solution {

  /** Computes the derivative of a polynomial.
    *
    * `xs` holds the coefficients of the polynomial
    * `xs(0) + xs(1) * x + xs(2) * x^2 + ...`.
    *
    * {{{
    * derivative(List(3.0, 1.0, 2.0, 4.0, 5.0)) // List(1.0, 4.0, 12.0, 20.0)
    * derivative(List(1.0, 2.0, 3.0))           // List(2.0, 6.0)
    * }}}
    *
    * @param xs the coefficients, from the lowest degree to the highest
    * @return the coefficients of the derivative, in the same form
    */
  def derivative(xs: List[Double]): List[Double] =
    xs.zipWithIndex.drop(1).map { case (coefficient, power) => coefficient * power.toDouble }
}
