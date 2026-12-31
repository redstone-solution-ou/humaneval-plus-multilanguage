import kotlin.math.abs

fun check(c: Int, sideA: Double, sideB: Double, sideC: Double, expected: Double) {
    val result = triangleArea(sideA, sideB, sideC)
    val close = abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
    if (!close) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
