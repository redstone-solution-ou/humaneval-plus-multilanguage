private fun isVowel(ch: Char): Boolean = ch in "aeiouAEIOU"

/**
 * Finds the vowel closest to the right end of [word] that stands between two consonants
 * (case-sensitive).
 *
 * Vowels at the beginning and at the end of the word don't count. Returns an empty string
 * if no vowel meets the above condition.
 *
 * You may assume that [word] contains English letters only.
 *
 * Examples:
 * ```
 * getClosestVowel("yogurt") // "u"
 * getClosestVowel("FULL")   // "U"
 * getClosestVowel("quick")  // ""
 * getClosestVowel("ab")     // ""
 * ```
 */
fun getClosestVowel(word: String): String {
    for (i in word.length - 2 downTo 1) {
        if (isVowel(word[i]) && !isVowel(word[i - 1]) && !isVowel(word[i + 1])) {
            return word[i].toString()
        }
    }
    return ""
}
