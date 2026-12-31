/**
 * Finds how many times the given [substring] can be found in the original [string].
 * Overlapping occurrences are counted.
 *
 * Examples:
 * ```
 * howManyTimes("", "a")      // 0L
 * howManyTimes("aaa", "a")   // 3L
 * howManyTimes("aaaa", "aa") // 3L
 * ```
 */
fun howManyTimes(string: String, substring: String): Long {
    return (0..string.length - substring.length)
        .count { start -> string.startsWith(substring, start) }
        .toLong()
}
