/**
 * Given a list of non-negative integers, returns a sorted copy of it.
 *
 * The copy is sorted in ascending order if the sum of the first and the last element
 * of [array] is odd, and in descending order if that sum is even.
 *
 * Note: the given list must not be changed.
 *
 * Examples:
 * ```
 * sortArray(listOf()) == listOf<Long>()
 * sortArray(listOf(5L)) == listOf(5L)
 * sortArray(listOf(2L, 4L, 3L, 0L, 1L, 5L)) == listOf(0L, 1L, 2L, 3L, 4L, 5L)
 * sortArray(listOf(2L, 4L, 3L, 0L, 1L, 5L, 6L)) == listOf(6L, 5L, 4L, 3L, 2L, 1L, 0L)
 * ```
 */
fun sortArray(array: List<Long>): List<Long> {
    if (array.isEmpty()) return emptyList()
    // The parity of the sum stays correct even if the addition overflows.
    val sumIsOdd = (array.first() + array.last()) % 2L != 0L
    return if (sumIsOdd) array.sorted() else array.sortedDescending()
}
