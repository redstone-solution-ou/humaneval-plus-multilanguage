/**
 * Removes the strings that have an odd length from [words] and returns the
 * remaining strings in sorted order.
 *
 * The result is sorted by ascending length. Strings of the same length are
 * sorted alphabetically, in the natural order of [String] (so uppercase
 * letters come before lowercase letters).
 *
 * The list may contain duplicates, and the result keeps them.
 *
 * Examples:
 * ```
 * sortedListSum(listOf("aa", "a", "aaa")) == listOf("aa")
 * sortedListSum(listOf("ab", "a", "aaa", "cd")) == listOf("ab", "cd")
 * ```
 */
fun sortedListSum(words: List<String>): List<String> {
    return words
        .filter { it.length % 2 == 0 }
        .sortedWith(compareBy<String> { it.length }.thenBy { it })
}
