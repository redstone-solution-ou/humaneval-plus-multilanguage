/**
 * Compares two values that represent real numbers and returns the larger one,
 * unchanged and in its given type. Returns `null` if the values are equal.
 *
 * Each argument is a [Long], a [Double], or a [String] representing a real number.
 * The values are compared by their numeric value as a [Double].
 *
 * Note: if a real number is represented as a string, the decimal separator
 * might be `.` or `,`.
 *
 * Examples:
 * ```
 * compareOne(1L, 2.5)     // 2.5
 * compareOne(1L, "2,3")   // "2,3"
 * compareOne("5,1", "6")  // "6"
 * compareOne("1", 1L)     // null
 * ```
 */
fun compareOne(a: Any, b: Any): Any? {
    val x = numericValue(a)
    val y = numericValue(b)
    return when {
        x > y -> a
        x < y -> b
        else -> null
    }
}

private fun numericValue(value: Any): Double = when (value) {
    is Number -> value.toDouble()
    is String -> value.replace(',', '.').toDouble()
    else -> throw IllegalArgumentException("Not a real number: $value")
}
