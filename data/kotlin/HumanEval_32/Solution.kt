import kotlin.math.abs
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
    // Newton's method from 0: it converges to a zero of small magnitude,
    // where the polynomial is evaluated accurately.
    val derivative = xs.indices.drop(1).map { xs[it] * it }
    var x = 0.0
    for (iteration in 0 until 1000) {
        val value = poly(xs, x)
        if (abs(value) < 1e-9) break
        val slope = poly(derivative, x)
        val next = x - value / slope
        if (slope == 0.0 || next.isNaN() || next.isInfinite()) break
        x = next
    }
    if (abs(poly(xs, x)) <= 1e-6) return x

    // Otherwise bisect. Widen the interval until the polynomial changes sign over it.
    var begin = -1.0
    var end = 1.0
    while (poly(xs, begin) * poly(xs, end) > 0.0) {
        begin *= 2.0
        end *= 2.0
    }

    var beginValue = poly(xs, begin)
    val endValue = poly(xs, end)
    var best = if (abs(beginValue) <= abs(endValue)) begin else end
    var bestError = minOf(abs(beginValue), abs(endValue))

    // Bisect down to adjacent doubles, and keep the point with the smallest residual.
    while (bestError > 0.0) {
        val center = begin + (end - begin) / 2.0
        if (center <= begin || center >= end) break
        val centerValue = poly(xs, center)
        if (abs(centerValue) < bestError) {
            best = center
            bestError = abs(centerValue)
        }
        if (beginValue * centerValue > 0.0) {
            begin = center
            beginValue = centerValue
        } else {
            end = center
        }
    }
    return best
}
