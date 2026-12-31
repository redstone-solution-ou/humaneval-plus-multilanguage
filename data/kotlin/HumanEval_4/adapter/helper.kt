import kotlin.math.abs

fun closeTo(result: Double, expected: Double): Boolean =
    result == expected ||
        (result.isNaN() && expected.isNaN()) ||
        (expected.isFinite() && abs(result - expected) <= 1e-06 + 1e-7 * abs(expected))

fun check(c: Int, numbers: List<Double>, expected: Double) {
    val result = meanAbsoluteDeviation(numbers)
    if (!closeTo(result, expected)) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
