import kotlin.math.abs

fun isClose(result: Double, expected: Double): Boolean =
    result == expected || abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)

fun check(c: Int, numbers: List<Double>, expected: Pair<Double, Double>) {
    val result = findClosestElements(numbers)
    if (!isClose(result.first, expected.first) || !isClose(result.second, expected.second)) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
