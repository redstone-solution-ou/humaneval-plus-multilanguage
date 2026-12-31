/**
 * Given a list representing a branch of a tree that has non-negative integer nodes,
 * your task is to pluck one of the nodes and return it.
 * The plucked node should be the node with the smallest even value.
 * If multiple nodes with the same smallest even value are found, return the node that has
 * the smallest index.
 *
 * The plucked node should be returned in a list, `[smallestValue, itsIndex]`.
 * If there are no even values or the given list is empty, return an empty list.
 *
 * Example 1:
 * ```
 * pluck(listOf(4L, 2L, 3L)) == listOf(2L, 1L)
 * ```
 * Explanation: 2 has the smallest even value, and 2 has the smallest index.
 *
 * Example 2:
 * ```
 * pluck(listOf(1L, 2L, 3L)) == listOf(2L, 1L)
 * ```
 * Explanation: 2 has the smallest even value, and 2 has the smallest index.
 *
 * Example 3:
 * ```
 * pluck(emptyList()) == emptyList<Long>()
 * ```
 *
 * Example 4:
 * ```
 * pluck(listOf(5L, 0L, 3L, 0L, 4L, 2L)) == listOf(0L, 1L)
 * ```
 * Explanation: 0 is the smallest value, but there are two zeros,
 * so we will choose the first zero, which has the smallest index.
 *
 * Constraints:
 * - `0 <= arr.size <= 10000`
 * - every value in `arr` is at least 0
 */
fun pluck(arr: List<Long>): List<Long> {
    val plucked = arr.withIndex()
        .filter { it.value % 2 == 0L }
        .minByOrNull { it.value }
        ?: return emptyList()
    return listOf(plucked.value, plucked.index.toLong())
}
