/**
 * Returns the distinct elements that occur in both [l1] and [l2], sorted in ascending order.
 *
 * Examples:
 * ```
 * common(listOf(1, 4, 3, 34, 653, 2, 5), listOf(5, 7, 1, 5, 9, 653, 121)) // [1, 5, 653]
 * common(listOf(5, 3, 2, 8), listOf(3, 2)) // [2, 3]
 * ```
 */
fun common(l1: List<Long>, l2: List<Long>): List<Long> {
    return l1.intersect(l2.toSet()).sorted()
}
