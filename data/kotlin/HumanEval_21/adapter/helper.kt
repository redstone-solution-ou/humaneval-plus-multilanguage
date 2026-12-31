fun isClose(result: Double, expected: Double): Boolean =
    result == expected || Math.abs(result - expected) <= 1e-06 + 1e-7 * Math.abs(expected)

fun check(c: Int, numbers: List<Double>, expected: List<Double>) {
    val result = rescaleToUnit(numbers)
    val ok = result.size == expected.size &&
        result.indices.all { isClose(result[it], expected[it]) }
    if (!ok) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
