/**
 * Given a list [arr] of integers, finds the minimum number of elements that
 * need to be changed to make the list palindromic. A palindromic list is a list that
 * is read the same backwards and forwards. In one change, you can change one element
 * to any other element.
 *
 * For example:
 * ```
 * smallestChange(listOf(1, 2, 3, 5, 4, 7, 9, 6)) == 4L
 * smallestChange(listOf(1, 2, 3, 4, 3, 2, 2)) == 1L
 * smallestChange(listOf(1, 2, 3, 2, 1)) == 0L
 * ```
 */
fun smallestChange(arr: List<Long>): Long {
    return (0 until arr.size / 2)
        .count { i -> arr[i] != arr[arr.lastIndex - i] }
        .toLong()
}
