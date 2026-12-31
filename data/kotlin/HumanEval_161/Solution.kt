/**
 * Swaps the case of every letter of [s]: lowercase letters become uppercase and uppercase
 * letters become lowercase. All other characters stay as they are.
 *
 * If [s] contains no letters at all, returns [s] reversed instead.
 *
 * The string can hold non-ASCII text. A character is a Unicode code point, not a byte or a
 * UTF-16 unit, so a surrogate pair counts as one character and is never split.
 * A letter is any code point of a Unicode letter category (L*), including letters without case,
 * which stay as they are, as do titlecase letters such as `ǅ`. Each letter is converted on its
 * own, independently of its neighbours and of the locale, with the full Unicode case mapping,
 * so one letter can become several characters (`ß` becomes `SS`).
 *
 * Examples:
 * ```
 * solve("1234") == "4321"
 * solve("ab") == "AB"
 * solve("#a@C") == "#A@c"
 * ```
 */
fun solve(s: String): String {
    val codePoints = codePointsOf(s)
    return if (codePoints.any { Character.isLetter(it) }) {
        codePoints.joinToString("") { swapCase(it) }
    } else {
        codePoints.asReversed().joinToString("") { codePointToString(it) }
    }
}

private fun codePointsOf(s: String): List<Int> {
    val result = ArrayList<Int>(s.length)
    var i = 0
    while (i < s.length) {
        val codePoint = Character.codePointAt(s, i)
        result.add(codePoint)
        i += Character.charCount(codePoint)
    }
    return result
}

private fun codePointToString(codePoint: Int): String = String(Character.toChars(codePoint))

private fun swapCase(codePoint: Int): String {
    val text = codePointToString(codePoint)
    return when {
        !Character.isLetter(codePoint) -> text
        Character.isUpperCase(codePoint) -> text.lowercase()
        Character.isLowerCase(codePoint) -> text.uppercase()
        else -> text
    }
}
