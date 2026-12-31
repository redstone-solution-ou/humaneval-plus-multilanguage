import kotlin.math.abs

/**
 * Returns the product of the unit digits of [a] and [b].
 *
 * The unit digit of a negative number is the last digit of its absolute value,
 * so the unit digit of -15 is 5. The input is always valid.
 *
 * Examples:
 * ```
 * multiply(148, 412)   // 16
 * multiply(19, 28)     // 72
 * multiply(2020, 1851) // 0
 * multiply(14, -15)    // 20
 * ```
 */
fun multiply(a: Long, b: Long): Long {
    return abs(a % 10) * abs(b % 10)
}
