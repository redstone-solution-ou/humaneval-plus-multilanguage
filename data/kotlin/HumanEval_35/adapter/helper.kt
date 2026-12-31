import kotlin.math.abs

fun isClose(result: Double, expected: Double): Boolean =
    result == expected ||
        (expected.isFinite() && abs(result - expected) <= 1e-06 + 1e-7 * abs(expected))

fun check(c: Int, numbers: List<Double>, expected: Double) {
    val result = maxElement(numbers)
    if (!isClose(result, expected)) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
