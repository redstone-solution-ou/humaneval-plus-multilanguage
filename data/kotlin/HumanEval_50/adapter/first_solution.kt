/**
 * Returns [s] encoded by shifting every character by 5 in the alphabet.
 *
 * A character is a Unicode code point, not a byte or a UTF-16 unit. Each code point, including one
 * outside `'a'..'z'`, is encoded as one letter in `'a'..'z'`: its offset from `'a'` plus 5, modulo 26.
 */
fun encodeShift(s: String): String = buildString {
    s.codePoints().forEach { append('a' + (it + 5 - 'a'.code).mod(26)) }
}

/**
 * Takes a string [s] encoded with [encodeShift] and returns the decoded string.
 *
 * A character is a Unicode code point, not a byte or a UTF-16 unit. [s] may also contain code points
 * outside `'a'..'z'`. Each code point is decoded as exactly one letter in `'a'..'z'`, with the same
 * arithmetic as in [encodeShift] but shifting by 5 in the opposite direction: the offset from `'a'`
 * is reduced modulo 26 to a non-negative value.
 */
fun decodeShift(s: String): String {
    return buildString {
        s.codePoints().forEach { append('a' + (it - 5 - 'a'.code).mod(26)) }
    }
}
