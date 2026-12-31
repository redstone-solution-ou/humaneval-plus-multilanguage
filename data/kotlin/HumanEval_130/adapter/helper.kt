import kotlin.math.abs

fun close(result: Double, expected: Double): Boolean =
    result == expected || abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)

fun check(c: Int, n: Long, expected: List<Double>) {
    val result = tri(n)
    val same = result.size == expected.size &&
        result.indices.all { close(result[it], expected[it]) }
    if (!same) {
        throw AssertionError("case $c: result $result, expected $expected")
    }
}
