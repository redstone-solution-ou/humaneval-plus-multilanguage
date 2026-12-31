/**
 * Returns the greatest integer that is greater than zero and whose frequency in [numbers]
 * is greater than or equal to the value of the integer itself.
 *
 * The frequency of an integer is the number of times it appears in the list.
 * [numbers] is a non-empty list of positive integers.
 * If no such value exists, returns -1.
 *
 * Examples:
 * ```
 * search(listOf(4L, 1L, 2L, 2L, 3L, 1L)) == 2L
 * search(listOf(1L, 2L, 2L, 3L, 3L, 3L, 4L, 4L, 4L)) == 3L
 * search(listOf(5L, 5L, 4L, 4L, 4L)) == -1L
 * ```
 */
fun search(numbers: List<Long>): Long {
    val frequencies = numbers.groupingBy { it }.eachCount()
    return frequencies
        .filter { (value, count) -> value > 0L && count >= value }
        .keys
        .maxOrNull() ?: -1L
}
