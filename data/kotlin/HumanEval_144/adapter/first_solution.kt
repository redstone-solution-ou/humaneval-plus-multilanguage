/**
 * Simplifies the expression `x * n` and tells whether it evaluates to a whole number.
 *
 * Both [x] and [n] are string representations of a fraction, in the format
 * `<numerator>/<denominator>`, where both the numerator and the denominator are
 * positive whole numbers.
 *
 * You can assume that [x] and [n] are valid fractions, and that they do not have
 * zero as denominator.
 *
 * Examples:
 * ```
 * simplify("1/5", "5/1") == true
 * simplify("1/6", "2/1") == false
 * simplify("7/10", "10/2") == false
 * ```
 *
 * @return `true` if `x * n` evaluates to a whole number, and `false` otherwise.
 */
fun simplify(x: String, n: String): Boolean {
    // The products can exceed the range of Long, so compute them with BigInteger.
    val (xNumerator, xDenominator) = x.split("/").map { it.trim().toBigInteger() }
    val (nNumerator, nDenominator) = n.split("/").map { it.trim().toBigInteger() }
    val numerator = xNumerator * nNumerator
    val denominator = xDenominator * nDenominator
    return (numerator % denominator).signum() == 0
}
