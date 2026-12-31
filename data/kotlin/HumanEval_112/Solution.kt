/**
 * Deletes from [s] every character that also occurs in [c], then checks whether the
 * remaining string is a palindrome.
 *
 * A string is called a palindrome if it reads the same backward as forward.
 *
 * Examples:
 * ```
 * reverseDelete("abcde", "ae")     // ("bcd", false)
 * reverseDelete("abcdef", "b")     // ("acdef", false)
 * reverseDelete("abcdedcba", "ab") // ("cdedc", true)
 * ```
 *
 * @return a pair of the remaining string and whether it is a palindrome
 */
fun reverseDelete(s: String, c: String): Pair<String, Boolean> {
    val remaining = codePoints(c).toSet().let { deleted ->
        codePoints(s).filter { it !in deleted }
    }
    val text = buildString { remaining.forEach { appendCodePoint(it) } }
    return Pair(text, remaining == remaining.reversed())
}

private fun codePoints(text: String): List<Int> = text.codePoints().toArray().toList()
