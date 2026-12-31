/**
 * Returns the biggest even integer in the inclusive range `[x, y]`,
 * or -1 if there is no such number.
 *
 * Both [x] and [y] are positive.
 *
 * For example:
 * ```
 * chooseNum(12L, 15L) == 14L
 * chooseNum(13L, 12L) == -1L
 * ```
 */
fun chooseNum(x: Long, y: Long): Long {
    val candidate = if (y % 2L == 0L) y else y - 1L
    return if (candidate >= x) candidate else -1L
}
