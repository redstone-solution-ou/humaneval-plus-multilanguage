/**
 * Given a string [s] and a natural number [n], returns a list of all words from [s]
 * that contain exactly [n] consonants, in the order in which these words appear in [s].
 *
 * If the string [s] is empty, the function returns an empty list.
 *
 * Note: you may assume the input string contains only letters and spaces.
 *
 * Examples:
 * ```
 * selectWords("Mary had a little lamb", 4) // ["little"]
 * selectWords("Mary had a little lamb", 3) // ["Mary", "lamb"]
 * selectWords("simple white space", 2) // []
 * selectWords("Hello world", 4) // ["world"]
 * selectWords("Uncle sam", 3) // ["Uncle"]
 * ```
 */
fun selectWords(s: String, n: Long): List<String> {
    return s.split(Regex("\\s+"))
        .filter { word -> word.isNotEmpty() && countConsonants(word) == n }
}

private fun countConsonants(word: String): Long =
    word.count { it.lowercaseChar() !in "aeiou" }.toLong()
