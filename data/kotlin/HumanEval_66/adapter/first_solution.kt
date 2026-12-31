/**
 * Returns the sum of the character codes (ASCII codes) of the uppercase characters in [s].
 * All other characters are ignored, and the sum is 0 if there are no uppercase characters.
 *
 * Examples:
 * ```
 * digitSum("") == 0L
 * digitSum("abAB") == 131L
 * digitSum("abcCd") == 67L
 * digitSum("helloE") == 69L
 * digitSum("woArBld") == 131L
 * digitSum("aAaaaXa") == 153L
 * ```
 */
fun digitSum(s: String): Long {
    var sum = 0L
    for (ch in s) {
        if (ch.isUpperCase()) {
            sum += ch.code.toLong()
        }
    }
    return sum
}
