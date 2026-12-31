/**
 * Determines whether it is possible to exchange elements between two lists of numbers
 * so that [lst1] becomes a list of only even numbers.
 *
 * There is no limit on the number of elements exchanged between [lst1] and [lst2].
 *
 * Returns `"YES"` if elements can be exchanged between [lst1] and [lst2] so that all the
 * elements of [lst1] are even, and `"NO"` otherwise.
 *
 * For example:
 * ```
 * exchange(listOf(1L, 2L, 3L, 4L), listOf(1L, 2L, 3L, 4L)) // "YES"
 * exchange(listOf(1L, 2L, 3L, 4L), listOf(1L, 5L, 3L, 4L)) // "NO"
 * ```
 *
 * It is assumed that the input lists are non-empty.
 */
fun exchange(lst1: List<Long>, lst2: List<Long>): String {
    val oddsToReplace = lst1.count { it % 2L != 0L }
    val evensAvailable = lst2.count { it % 2L == 0L }
    return if (evensAvailable >= oddsToReplace) "YES" else "NO"
}
