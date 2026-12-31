/**
 * Returns the strings of [strings] that start with [prefix], in their original order.
 *
 * Strings may contain non-ASCII text. A character is a Unicode code point,
 * not a byte or a UTF-16 unit.
 *
 * Examples:
 * ```
 * filterByPrefix(emptyList(), "a") // []
 * filterByPrefix(listOf("abc", "bcd", "cde", "array"), "a") // ["abc", "array"]
 * ```
 */
fun filterByPrefix(strings: List<String>, prefix: String): List<String> {
    return strings.filter { it.startsWith(prefix) }
}
