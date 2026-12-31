/**
 * From a list of integers, removes all elements that occur more than once.
 *
 * Keeps the order of the elements left the same as in the input.
 *
 * ```
 * removeDuplicates(listOf(1L, 2L, 3L, 2L, 4L)) // [1, 3, 4]
 * ```
 */
fun removeDuplicates(numbers: List<Long>): List<Long> {
    val counts = numbers.groupingBy { it }.eachCount()
    return numbers.filter { counts[it] == 1 }
}
