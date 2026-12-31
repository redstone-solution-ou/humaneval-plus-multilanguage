/**
 * Determines whether [arr] can be sorted in non-decreasing order by performing
 * the following operation any number of times (including zero): a right shift.
 *
 * One right shift moves every element of the list by one position to the right;
 * the last element moves to the starting position, i.e. index 0.
 *
 * Returns `true` if the sorted list can be obtained with this operation, and
 * `false` otherwise. If the given list is empty, returns `true`.
 *
 * Note: the given list is guaranteed to have unique elements.
 *
 * Examples:
 *
 * ```
 * moveOneBall(listOf(3L, 4L, 5L, 1L, 2L)) // true
 * ```
 * Explanation: by performing 2 right shifts, non-decreasing order can be
 * achieved for the given list.
 *
 * ```
 * moveOneBall(listOf(3L, 5L, 4L, 1L, 2L)) // false
 * ```
 * Explanation: it is not possible to get non-decreasing order for the given
 * list by performing any number of right shifts.
 */
fun moveOneBall(arr: List<Long>): Boolean {
    // A rotation of a sorted list has at most one descent, counted cyclically.
    val descents = arr.indices.count { i -> arr[i] > arr[(i + 1) % arr.size] }
    return descents <= 1
}
