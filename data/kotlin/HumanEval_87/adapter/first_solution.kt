/**
 * You are given two-dimensional data as nested lists. It is similar to a matrix,
 * but unlike in a matrix, each row may contain a different number of columns.
 *
 * Given [lst] and an integer [x], finds all occurrences of [x] in the data and
 * returns a list of pairs, `(row, column)`, the coordinates of each occurrence,
 * with indices starting at 0.
 *
 * The coordinates are sorted by row in ascending order, and the coordinates
 * within the same row are sorted by column in descending order.
 *
 * Examples:
 * ```
 * getRow(
 *     listOf(
 *         listOf(1L, 2L, 3L, 4L, 5L, 6L),
 *         listOf(1L, 2L, 3L, 4L, 1L, 6L),
 *         listOf(1L, 2L, 3L, 4L, 5L, 1L),
 *     ),
 *     1L,
 * ) == listOf(Pair(0L, 0L), Pair(1L, 4L), Pair(1L, 0L), Pair(2L, 5L), Pair(2L, 0L))
 *
 * getRow(listOf(), 1L) == listOf<Pair<Long, Long>>()
 *
 * getRow(listOf(listOf(), listOf(1L), listOf(1L, 2L, 3L)), 3L) == listOf(Pair(2L, 2L))
 * ```
 */
fun getRow(lst: List<List<Long>>, x: Long): List<Pair<Long, Long>> {
    val result = mutableListOf<Pair<Long, Long>>()
    for ((rowIndex, row) in lst.withIndex()) {
        for (columnIndex in row.indices.reversed()) {
            if (row[columnIndex] == x) {
                result.add(Pair(rowIndex.toLong(), columnIndex.toLong()))
            }
        }
    }
    return result
}
