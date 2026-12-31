import kotlin.math.ceil

/**
 * Returns the sum of the squares of the given [numbers], where each number is first
 * rounded up to the nearest integer (its ceiling).
 *
 * Returns 0 for an empty list.
 *
 * Examples:
 * ```
 * sumSquares(listOf(1.0, 2.0, 3.0)) // 14
 * sumSquares(listOf(1.0, 4.0, 9.0)) // 98
 * sumSquares(listOf(1.0, 3.0, 5.0, 7.0)) // 84
 * sumSquares(listOf(1.4, 4.2, 0.0)) // 29
 * sumSquares(listOf(-2.4, 1.0, 1.0)) // 6
 * ```
 */
fun sumSquares(numbers: List<Double>): Long =
    numbers.sumOf { number ->
        val rounded = ceil(number).toLong()
        rounded * rounded
    }
