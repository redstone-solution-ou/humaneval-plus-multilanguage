import kotlin.math.abs
import kotlin.math.max
import kotlin.math.pow

// The sum of the terms xs[i] * x^i, added left to right in doubles.
private fun evaluateSum(coefficients: List<Long>, x: Double): Double {
    var sum = 0.0
    for ((i, coefficient) in coefficients.withIndex()) {
        sum += coefficient.toDouble() * x.pow(i)
    }
    return sum
}

fun check(c: Int, xs: List<Long>, expected: Double) {
    val result = findZero(xs)
    val value = evaluateSum(xs, result)
    // The comparisons are false on NaN, so a NaN result is rejected.
    if (abs(value) <= 1e-4) return
    val d = 1e-6 * max(1.0, abs(result))
    val below = evaluateSum(xs, result - d)
    val above = evaluateSum(xs, result + d)
    val bracketed = below == 0.0 || above == 0.0 ||
        (below < 0.0 && above > 0.0) || (below > 0.0 && above < 0.0)
    if (!bracketed) {
        throw AssertionError("case $c: got $result, where the value is $value and no zero lies within $d; expected a zero such as $expected")
    }
}
