/**
 * Returns the median of the elements in the non-empty list [numbers].
 *
 * The list is not necessarily sorted. When it has an even number of elements,
 * the median is the mean of the two middle elements in sorted order.
 *
 * Examples:
 * ```
 * median(listOf(3.0, 1.0, 2.0, 4.0, 5.0)) // 3.0
 * median(listOf(-10.0, 4.0, 6.0, 1000.0, 10.0, 20.0)) // 8.0
 * ```
 */
fun median(numbers: List<Double>): Double {
    val sorted = numbers.sorted()
    val middle = sorted.size / 2
    return if (sorted.size % 2 == 1) {
        sorted[middle]
    } else {
        (sorted[middle - 1] + sorted[middle]) / 2.0
    }
}
