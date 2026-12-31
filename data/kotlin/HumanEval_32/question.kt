import kotlin.math.pow

/**
 * Evaluates the polynomial with coefficients [xs] at the point [x].
 *
 * Returns `xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n`.
 */
fun poly(xs: List<Long>, x: Double): Double {
    var sum = 0.0
    for ((i, coefficient) in xs.withIndex()) {
        sum += coefficient.toDouble() * x.pow(i)
    }
    return sum
}

/**
 * Finds a zero of a polynomial: a value `x` such that `poly(xs, x)` is 0.
 *
 * [xs] holds the coefficients of the polynomial, from the constant term up.
 * The function returns only one zero, even if there are many.
 * Moreover, [xs] always has an even number of coefficients and its last
 * coefficient is not zero, which guarantees that a solution exists.
 *
 * Examples (results rounded to 2 decimal places):
 * ```
 * findZero(listOf(1L, 2L)) // -0.5, for f(x) = 1 + 2x
 * findZero(listOf(-6L, 11L, -6L, 1L)) // 1.0, for (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
 * ```
 */
fun findZero(xs: List<Long>): Double {
    TODO("not implemented")
}
