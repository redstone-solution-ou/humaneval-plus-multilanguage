/**
 * Returns whether the given [numbers] are sorted in ascending order.
 *
 * If the list has more than one duplicate of the same number (that is, the same
 * number occurs more than twice), returns `false`. Assume that there are no
 * negative numbers.
 *
 * Examples:
 * ```
 * isSorted(listOf(5)) // true
 * isSorted(listOf(1, 2, 3, 4, 5)) // true
 * isSorted(listOf(1, 3, 2, 4, 5)) // false
 * isSorted(listOf(1, 2, 3, 4, 5, 6)) // true
 * isSorted(listOf(1, 2, 3, 4, 5, 6, 7)) // true
 * isSorted(listOf(1, 3, 2, 4, 5, 6, 7)) // false
 * isSorted(listOf(1, 2, 2, 3, 3, 4)) // true
 * isSorted(listOf(1, 2, 2, 2, 3, 4)) // false
 * ```
 */
fun isSorted(numbers: List<Long>): Boolean {
    val ascending = numbers.zipWithNext().all { (a, b) -> a <= b }
    // In a sorted list, equal numbers are adjacent, so three equal numbers
    // always appear as a run in which the first equals the third.
    return ascending && numbers.windowed(3).none { it[0] == it[2] }
}
