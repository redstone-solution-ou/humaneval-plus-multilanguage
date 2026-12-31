/** The result of [splitWords]: either the words of the text, or a count of letters. */
sealed interface SplitResult {
    /** The words of the text, in order. */
    data class Words(val words: List<String>) : SplitResult

    /** The number of lowercase letters with an odd position in the alphabet. */
    data class Count(val count: Long) : SplitResult
}

/**
 * Splits the string [txt] into words.
 *
 * - If [txt] contains whitespace, returns the [SplitResult.Words] obtained by splitting it on whitespace.
 * - Otherwise, if [txt] contains commas, returns the [SplitResult.Words] obtained by splitting it on `','`.
 * - Otherwise, returns the [SplitResult.Count] of the lowercase letters of [txt] that have an odd
 *   position in the alphabet, where `'a'` has position 0, `'b'` has position 1, ... and `'z'` has position 25.
 *
 * Examples:
 * ```
 * splitWords("Hello world!") == SplitResult.Words(listOf("Hello", "world!"))
 * splitWords("Hello,world!") == SplitResult.Words(listOf("Hello", "world!"))
 * splitWords("abcdef") == SplitResult.Count(3L)
 * ```
 */
fun splitWords(txt: String): SplitResult {
    return when {
        txt.any { it.isWhitespace() } -> SplitResult.Words(splitOn(txt) { it.isWhitespace() })
        // A split gives words: consecutive, leading and trailing separators give no empty word.
        ',' in txt -> SplitResult.Words(splitOn(txt) { it == ',' })
        else -> SplitResult.Count(txt.count { it in 'a'..'z' && (it - 'a') % 2 == 1 }.toLong())
    }
}

private fun splitOn(text: String, isSeparator: (Char) -> Boolean): List<String> {
    val words = mutableListOf<String>()
    val current = StringBuilder()
    for (ch in text) {
        if (!isSeparator(ch)) {
            current.append(ch)
        } else if (current.isNotEmpty()) {
            words.add(current.toString())
            current.clear()
        }
    }
    if (current.isNotEmpty()) {
        words.add(current.toString())
    }
    return words
}
