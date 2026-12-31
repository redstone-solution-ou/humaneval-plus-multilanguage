/**
 * Returns the longest string of [strings].
 *
 * If several strings share the greatest length, returns the first one of them.
 * Returns `null` if the list is empty.
 *
 * The strings may contain non-ASCII text. The length of a string is its number of
 * Unicode code points, not its number of bytes or UTF-16 units (`Char`s): a character
 * above U+FFFF counts as one.
 *
 * Examples:
 * ```
 * longest(listOf()) == null
 * longest(listOf("a", "b", "c")) == "a"
 * longest(listOf("a", "bb", "ccc")) == "ccc"
 * ```
 */
fun longest(strings: List<String>): String? {
    return strings.maxByOrNull { it.codePointCount(0, it.length) }
}
