import kotlin.math.abs

fun close(result: Double, expected: Double): Boolean =
    result == expected || abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)

fun check(c: Int, numbers: List<Double>, expected: List<Double>) {
    val result = getPositive(numbers)
    val ok = result.size == expected.size &&
        result.indices.all { close(result[it], expected[it]) }
    if (!ok) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
