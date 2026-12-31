/**
 * Returns the derivative of a polynomial.
 *
 * [xs] holds the coefficients of the polynomial, from the lowest degree to the highest:
 * `xs[0] + xs[1] * x + xs[2] * x^2 + ...`
 *
 * The result holds the coefficients of the derivative in the same form.
 *
 * Examples:
 * ```
 * derivative(listOf(3.0, 1.0, 2.0, 4.0, 5.0)) // [1.0, 4.0, 12.0, 20.0]
 * derivative(listOf(1.0, 2.0, 3.0)) // [2.0, 6.0]
 * ```
 */
fun derivative(xs: List<Double>): List<Double> {
    return xs.drop(1).mapIndexed { i, coefficient -> (i + 1) * coefficient }
}
