/**
 * Returns a list of all non-empty prefixes of [string], from shortest to longest.
 *
 * A character is a Unicode code point, not a byte or a UTF-16 unit: each prefix is one
 * code point longer than the previous one, and a surrogate pair is never split.
 *
 * Examples:
 * ```
 * allPrefixes("abc") // ["a", "ab", "abc"]
 * ```
 */
fun allPrefixes(string: String): List<String> {
    val prefixes = mutableListOf<String>()
    var end = 0
    while (end < string.length) {
        end += Character.charCount(string.codePointAt(end))
        prefixes.add(string.substring(0, end))
    }
    return prefixes
}
