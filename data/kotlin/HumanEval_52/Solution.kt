/**
 * Returns `true` if all numbers in the list [numbers] are strictly below [threshold].
 *
 * Examples:
 * ```
 * belowThreshold(listOf(1.0, 2.0, 4.0, 10.0), 100.0) // true
 * belowThreshold(listOf(1.0, 20.0, 4.0, 10.0), 5.0) // false
 * ```
 */
fun belowThreshold(numbers: List<Double>, threshold: Double): Boolean {
    return numbers.all { it < threshold }
}
