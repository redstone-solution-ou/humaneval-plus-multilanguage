fun matches(result: Any?, expected: Any?): Boolean {
    if (expected is Double) {
        if (result !is Double) return false
        val r: Double = result
        val e: Double = expected
        if (r == e) return true
        return e.isFinite() && r.isFinite() &&
            kotlin.math.abs(r - e) <= 1e-06 + 1e-7 * kotlin.math.abs(e)
    }
    return result == expected
}

fun show(value: Any?): String = if (value is String) "\"$value\"" else value.toString()

fun check(c: Int, a: Any, b: Any, expected: Any?) {
    val result = compareOne(a, b)
    if (!matches(result, expected)) {
        throw AssertionError("case $c: got ${show(result)}, expected ${show(expected)}")
    }
}
