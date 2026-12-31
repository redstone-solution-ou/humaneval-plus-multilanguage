/**
 * Concatenates a list of strings into a single string.
 *
 * The strings can hold any Unicode text. A character is a Unicode code point,
 * not a byte or a UTF-16 unit, and every character is kept unchanged and in order.
 *
 * Examples:
 * ```
 * concatenate(emptyList()) // ""
 * concatenate(listOf("a", "b", "c")) // "abc"
 * ```
 */
fun concatenate(strings: List<String>): String {
    return strings.joinToString("")
}
