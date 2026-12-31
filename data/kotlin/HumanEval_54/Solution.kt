/**
 * Checks if two words have the same characters, regardless of how many times
 * each character occurs and in which order.
 *
 * Examples:
 * ```
 * sameChars("eabcdzzzz", "dddzzzzzzzddeddabc") // true
 * sameChars("abcd", "dddddddabc") // true
 * sameChars("dddddddabc", "abcd") // true
 * sameChars("eabcd", "dddddddabc") // false
 * sameChars("abcd", "dddddddabce") // false
 * sameChars("eabcdzzzz", "dddzzzzzzzddddabc") // false
 * ```
 */
fun sameChars(s0: String, s1: String): Boolean {
    return distinctCodePoints(s0) == distinctCodePoints(s1)
}

private fun distinctCodePoints(s: String): Set<Int> = s.codePoints().toArray().toSet()
