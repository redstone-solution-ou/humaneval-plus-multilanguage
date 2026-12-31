fun isClose(result: Double, expected: Double): Boolean {
    if (expected.isNaN()) return result.isNaN()
    if (expected.isInfinite() || result.isInfinite()) return result == expected
    return Math.abs(result - expected) <= 1e-06 + 1e-7 * Math.abs(expected)
}

fun check(c: Int, side: Double, height: Double, expected: Double) {
    val result = triangleArea(side, height)
    if (!isClose(result, expected)) {
        throw AssertionError("case $c: triangleArea($side, $height) returned $result, expected $expected")
    }
}
