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
    TODO("not implemented")
}
