/**
 * Returns the number of vowels in [s], a string representing a word.
 *
 * Vowels in this case are 'a', 'e', 'i', 'o' and 'u', in lower or upper case.
 * Here, 'y' is also a vowel, but only when it is at the end of the given word.
 *
 * Example:
 * ```
 * vowelsCount("abcde") // 2
 * vowelsCount("ACEDY") // 3
 * ```
 */
fun vowelsCount(s: String): Long {
    val vowels = s.count { it in "aeiouAEIOU" }.toLong()
    val endsWithY = s.endsWith('y') || s.endsWith('Y')
    return if (endsWithY) vowels + 1L else vowels
}
