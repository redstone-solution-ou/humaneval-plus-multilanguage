import kotlin.math.abs

fun sameValue(result: Any, expected: Any): Boolean {
    if (result == expected) return true
    if (result !is Double || expected !is Double) return false
    return expected.isFinite() && abs(result - expected) <= 1e-06 + 1e-7 * abs(expected)
}

fun <T : Comparable<T>> check(c: Int, l: List<T>, expected: List<T>) {
    val result = sortEven(l)
    val same = result.size == expected.size &&
        result.indices.all { sameValue(result[it], expected[it]) }
    if (!same) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
