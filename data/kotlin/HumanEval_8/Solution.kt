/**
 * Returns a [Pair] consisting of the sum and the product of all the integers in [numbers].
 *
 * The sum of an empty list is 0 and the product of an empty list is 1.
 *
 * Examples:
 * ```
 * sumProduct(listOf()) // (0, 1)
 * sumProduct(listOf(1L, 2L, 3L, 4L)) // (10, 24)
 * ```
 */
fun sumProduct(numbers: List<Long>): Pair<Long, Long> {
    var sum = 0L
    var product = 1L
    for (number in numbers) {
        sum += number
        product *= number
    }
    return Pair(sum, product)
}
