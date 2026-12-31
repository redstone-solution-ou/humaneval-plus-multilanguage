private val romanNumerals = listOf(
    1000L to "m",
    900L to "cm",
    500L to "d",
    400L to "cd",
    100L to "c",
    90L to "xc",
    50L to "l",
    40L to "xl",
    10L to "x",
    9L to "ix",
    5L to "v",
    4L to "iv",
    1L to "i",
)

/**
 * Given a positive integer, returns its Roman numeral equivalent as a string, in lowercase.
 *
 * Restrictions: `1 <= number <= 1000`
 *
 * Examples:
 * ```
 * intToMiniRoman(19L) == "xix"
 * intToMiniRoman(152L) == "clii"
 * intToMiniRoman(426L) == "cdxxvi"
 * ```
 */
fun intToMiniRoman(number: Long): String {
    var remaining = number
    return buildString {
        for ((value, numeral) in romanNumerals) {
            while (remaining >= value) {
                append(numeral)
                remaining -= value
            }
        }
    }
}
