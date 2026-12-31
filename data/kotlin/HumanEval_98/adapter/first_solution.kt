/**
 * Given a string [s], counts the uppercase vowels (`A`, `E`, `I`, `O`, `U`) at even indices.
 *
 * For example:
 * ```
 * countUpper("aBCdEf") // returns 1
 * countUpper("abcdefg") // returns 0
 * countUpper("dBBE") // returns 0
 * ```
 */
fun countUpper(s: String): Long {
    var count = 0L
    for (i in s.indices step 2) {
        if (s[i] in "AEIOU") count++
    }
    return count
}
