fun close(result: Double, expected: Double): Boolean =
    result == expected || Math.abs(result - expected) <= 1e-06 + 1e-7 * Math.abs(expected)

fun check(c: Int, xs: List<Double>, expected: List<Double>) {
    val result = derivative(xs)
    val same = result.size == expected.size &&
        result.indices.all { close(result[it], expected[it]) }
    if (!same) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
