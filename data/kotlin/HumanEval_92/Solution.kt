/**
 * Takes three numbers and returns `true` if one of them is equal to the sum of the other two
 * and all three are integers. Returns `false` in any other case.
 *
 * A number is an integer if its runtime type is an integer type, such as [Int] or [Long].
 * A [Double] is never an integer, even if it has no fractional part (for example `3.0`).
 * The arguments can be any [Long] values, and the comparison uses the exact mathematical sum,
 * without overflow.
 *
 * Examples:
 * ```
 * anyInt(5, 2, 7) // true
 * anyInt(3, 2, 2) // false
 * anyInt(3, -2, 1) // true
 * anyInt(3.6, -2.2, 2) // false
 * ```
 */
fun anyInt(x: Number, y: Number, z: Number): Boolean {
    if (!isInteger(x) || !isInteger(y) || !isInteger(z)) return false
    val a = x.toLong().toBigInteger()
    val b = y.toLong().toBigInteger()
    val c = z.toLong().toBigInteger()
    return a + b == c || a + c == b || b + c == a
}

private fun isInteger(n: Number): Boolean =
    n is Long || n is Int || n is Short || n is Byte
