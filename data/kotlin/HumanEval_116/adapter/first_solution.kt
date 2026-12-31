import kotlin.math.abs

/**
 * Returns the integers of [arr] sorted in ascending order by the number of ones
 * in their binary representation. Integers with the same number of ones are
 * sorted by their value, in ascending order.
 *
 * For a negative integer, count the ones in the binary representation of its
 * absolute value: for example, -5 has two ones, as 5 (`101`) does.
 *
 * Examples:
 * ```
 * sortArray(listOf(1, 5, 2, 3, 4)) == listOf(1L, 2L, 4L, 3L, 5L)
 * sortArray(listOf(-2, -3, -4, -5, -6)) == listOf(-4L, -2L, -6L, -5L, -3L)
 * sortArray(listOf(1, 0, 2, 3, 4)) == listOf(0L, 1L, 2L, 4L, 3L)
 * ```
 */
fun sortArray(arr: List<Long>): List<Long> {
    return arr.sortedWith(compareBy<Long> { abs(it).countOneBits() }.thenBy { it })
}
