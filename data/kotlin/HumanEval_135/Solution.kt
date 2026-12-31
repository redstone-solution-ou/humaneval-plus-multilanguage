/**
 * Returns the largest index of an element which is not greater than or equal to
 * the element immediately preceding it. If no such element exists, returns -1.
 * The given list will not contain duplicate values.
 *
 * Examples:
 * ```
 * canArrange(listOf(1.0, 2.0, 4.0, 3.0, 5.0)) == 3L
 * canArrange(listOf(1.0, 2.0, 3.0)) == -1L
 * ```
 */
fun canArrange(arr: List<Double>): Long {
    for (i in arr.lastIndex downTo 1) {
        if (arr[i] < arr[i - 1]) return i.toLong()
    }
    return -1L
}
