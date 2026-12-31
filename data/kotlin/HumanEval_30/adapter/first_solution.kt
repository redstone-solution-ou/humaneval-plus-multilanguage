/**
 * Returns only the positive numbers in the list [numbers], in their original order.
 *
 * Examples:
 * ```
 * getPositive(listOf(-1.0, 2.0, -4.0, 5.0, 6.0)) // [2.0, 5.0, 6.0]
 * getPositive(listOf(5.0, 3.0, -5.0, 2.0, -3.0, 3.0, 9.0, 0.0, 123.0, 1.0, -10.0)) // [5.0, 3.0, 2.0, 3.0, 9.0, 123.0, 1.0]
 * ```
 */
fun getPositive(numbers: List<Double>): List<Double> {
    return numbers.filter { it > 0.0 }
}
