/**
 * Returns [text] without its vowels.
 *
 * The vowels are the letters a, e, i, o and u, in lower case and in upper case.
 * All other characters stay unchanged and in their original order.
 *
 * Examples:
 * ```
 * removeVowels("") == ""
 * removeVowels("abcdef\nghijklm") == "bcdf\nghjklm"
 * removeVowels("abcdef") == "bcdf"
 * removeVowels("aaaaa") == ""
 * removeVowels("aaBAA") == "B"
 * removeVowels("zbcd") == "zbcd"
 * ```
 */
fun removeVowels(text: String): String {
    return text.filterNot { it in "aeiouAEIOU" }
}
