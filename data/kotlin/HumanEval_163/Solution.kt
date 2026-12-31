/**
 * Given two positive integers [a] and [b], returns the even digits between [a]
 * and [b] (both inclusive), in ascending order.
 *
 * For example:
 * ```
 * generateIntegers(2, 8) // => [2, 4, 6, 8]
 * generateIntegers(8, 2) // => [2, 4, 6, 8]
 * generateIntegers(10, 14) // => []
 * ```
 */
fun generateIntegers(a: Long, b: Long): List<Long> {
    val lower = minOf(a, b)
    val upper = maxOf(a, b)
    return listOf(2L, 4L, 6L, 8L).filter { it in lower..upper }
}
