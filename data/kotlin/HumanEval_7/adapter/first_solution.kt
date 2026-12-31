/**
 * Returns the strings from [strings] that contain the given [substring], in their original order.
 *
 * Examples:
 * ```
 * filterBySubstring(emptyList(), "a") // []
 * filterBySubstring(listOf("abc", "bacd", "cde", "array"), "a") // ["abc", "bacd", "array"]
 * ```
 */
fun filterBySubstring(strings: List<String>, substring: String): List<String> {
    return strings.filter { substring in it }
}
