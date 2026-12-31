/**
 * Given a string of lowercase letters separated by spaces (U+0020), returns a map from
 * the letter with the most repetitions to its count.
 * If several letters have the same highest count, the map contains all of them.
 *
 * The text can contain non-ASCII letters. A letter is one Unicode code point, not a byte
 * or a UTF-16 unit, so each key of the map is a [String] that holds a single code point
 * (which can take two [Char] values).
 *
 * The order of the entries in the map does not matter.
 *
 * Examples:
 * ```
 * histogram("a b c") == mapOf("a" to 1L, "b" to 1L, "c" to 1L)
 * histogram("a b b a") == mapOf("a" to 2L, "b" to 2L)
 * histogram("a b c a b") == mapOf("a" to 2L, "b" to 2L)
 * histogram("b b b b a") == mapOf("b" to 4L)
 * histogram("") == emptyMap<String, Long>()
 * ```
 */
fun histogram(text: String): Map<String, Long> {
    val counts = text.split(' ')
        .filter { it.isNotEmpty() }
        .groupingBy { it }
        .eachCount()
    val highest = counts.values.maxOrNull() ?: return emptyMap()
    return counts
        .filterValues { it == highest }
        .mapValues { it.value.toLong() }
}
