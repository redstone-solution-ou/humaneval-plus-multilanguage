/**
 * Encodes [message] by swapping the case of every letter and replacing every vowel
 * with the letter that appears 2 places after that vowel in the English alphabet.
 *
 * You may assume that the message contains only letters (and spaces, as in the second example).
 *
 * Examples:
 * ```
 * encode("test") // "TGST"
 * encode("This is a message") // "tHKS KS C MGSSCGG"
 * ```
 */
fun encode(message: String): String {
    val swapped = buildString(message.length) {
        for (ch in message) {
            when {
                ch.isUpperCase() -> append(ch.lowercase())
                ch.isLowerCase() -> append(ch.uppercase())
                else -> append(ch)
            }
        }
    }
    return buildString(swapped.length) {
        for (ch in swapped) {
            append(if (ch in VOWELS) ch + 2 else ch)
        }
    }
}

private const val VOWELS = "aeiouAEIOU"
