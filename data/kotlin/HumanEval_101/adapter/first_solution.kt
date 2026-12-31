/**
 * Splits [s], a string of words separated by commas or spaces, into its words.
 *
 * Any whitespace character counts as a space. Consecutive separators act as a single
 * one, so the result never contains empty strings.
 *
 * For example:
 * ```
 * wordsString("Hi, my name is John") == listOf("Hi", "my", "name", "is", "John")
 * wordsString("One, two, three, four, five, six") == listOf("One", "two", "three", "four", "five", "six")
 * ```
 *
 * @param s the string to split
 * @return the words of [s], in order
 */
fun wordsString(s: String): List<String> {
    val words = mutableListOf<String>()
    val current = StringBuilder()
    for (ch in s) {
        if (ch == ',' || ch.isWhitespace()) {
            if (current.isNotEmpty()) {
                words.add(current.toString())
                current.clear()
            }
        } else {
            current.append(ch)
        }
    }
    if (current.isNotEmpty()) {
        words.add(current.toString())
    }
    return words
}
