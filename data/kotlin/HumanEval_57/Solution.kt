/**
 * Returns `true` if the elements of [numbers] are monotonically increasing or decreasing.
 *
 * Examples:
 * ```
 * monotonic(listOf(1L, 2L, 4L, 20L)) // true
 * monotonic(listOf(1L, 20L, 4L, 10L)) // false
 * monotonic(listOf(4L, 1L, 0L, -10L)) // true
 * ```
 */
fun monotonic(numbers: List<Long>): Boolean {
    val pairs = numbers.zipWithNext()
    return pairs.all { (a, b) -> a <= b } || pairs.all { (a, b) -> a >= b }
}
