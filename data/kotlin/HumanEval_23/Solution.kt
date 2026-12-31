/**
 * Returns the length of the given [string].
 *
 * The length is the number of characters, where a character is a Unicode code point,
 * not a byte or a UTF-16 code unit. The string may contain non-ASCII text.
 *
 * Examples:
 * ```
 * strlen("") == 0L
 * strlen("abc") == 3L
 * ```
 */
fun strlen(string: String): Long {
    return string.codePointCount(0, string.length).toLong()
}
