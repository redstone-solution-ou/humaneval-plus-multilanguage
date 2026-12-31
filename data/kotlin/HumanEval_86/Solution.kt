/**
 * Returns an ordered version of the string [s].
 *
 * In the ordered version, every word (words are separated by spaces) is replaced by
 * a new word whose characters are arranged in ascending order of their ASCII value.
 *
 * Note: keep the order of the words and the blank spaces of the sentence.
 *
 * For example:
 * ```
 * antiShuffle("Hi") // returns "Hi"
 * antiShuffle("hello") // returns "ehllo"
 * antiShuffle("Hello World!!!") // returns "Hello !!!Wdlor"
 * ```
 */
fun antiShuffle(s: String): String {
    return s.split(' ').joinToString(" ") { word -> sortCharacters(word) }
}

private fun sortCharacters(word: String): String {
    val codePoints = word.codePoints().sorted().toArray()
    return String(codePoints, 0, codePoints.size)
}
