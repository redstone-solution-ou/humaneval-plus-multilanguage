/**
 * Accepts a list of strings containing different words and returns the word
 * with the maximum number of unique characters. If multiple words have the
 * maximum number of unique characters, returns the one which comes first in
 * lexicographical order.
 *
 * Examples:
 * ```
 * findMax(listOf("name", "of", "string")) == "string"
 * findMax(listOf("name", "enam", "game")) == "enam"
 * findMax(listOf("aaaaaaa", "bb", "cc")) == "aaaaaaa"
 * ```
 */
fun findMax(words: List<String>): String {
    return words.minWith(
        compareByDescending<String> { it.toSet().size }.thenBy { it }
    )
}
