import kotlin.math.abs

fun sameValue(result: Any, expected: Any): Boolean {
    if (result == expected) return true
    return result is Double && expected is Double &&
        abs(result - expected) <= 1e-06 + 1e-7 * abs(expected) &&
        abs(expected) != Double.POSITIVE_INFINITY
}

fun <T : Comparable<T>> check(c: Int, list: List<T>, expected: List<T>) {
    val result = unique(list)
    val same = result.size == expected.size &&
        result.indices.all { sameValue(result[it], expected[it]) }
    if (!same) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
