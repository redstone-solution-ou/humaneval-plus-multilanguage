import kotlin.math.abs

fun closeEnough(result: Double, expected: Double): Boolean =
    result == expected ||
        (result.isNaN() && expected.isNaN()) ||
        (result.isFinite() && expected.isFinite() &&
            abs(result - expected) <= 1e-06 + 1e-7 * abs(expected))

fun check(c: Int, number: Double, expected: Double) {
    val result = truncateNumber(number)
    if (!closeEnough(result, expected)) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
