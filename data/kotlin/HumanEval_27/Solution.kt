/**
 * For a given string, flips lowercase characters to uppercase and uppercase characters to lowercase.
 *
 * The string can hold non-ASCII text. A character is a Unicode code point, not a byte or a UTF-16 unit.
 * Characters that are neither lowercase nor uppercase (digits, punctuation, titlecase letters, ...)
 * stay unchanged.
 *
 * The conversions are the full, locale-independent Unicode case mappings, so one character can become
 * several: `'ß'` becomes `"SS"`. A capital sigma `'Σ'` becomes the final form `'ς'` at the end of a word
 * (the Unicode Final_Sigma condition, evaluated on the original string), and `'σ'` elsewhere.
 *
 * Example:
 * ```
 * flipCase("Hello") // "hELLO"
 * ```
 */
fun flipCase(string: String): String {
    val result = StringBuilder(string.length)
    var i = 0
    while (i < string.length) {
        val cp = string.codePointAt(i)
        val next = i + Character.charCount(cp)
        when {
            cp == CAPITAL_SIGMA ->
                result.append(if (isFinalSigma(string, i, next)) '\u03C2' else '\u03C3')
            Character.isUpperCase(cp) -> result.append(Character.toString(cp).lowercase())
            Character.isLowerCase(cp) -> result.append(Character.toString(cp).uppercase())
            else -> result.appendCodePoint(cp)
        }
        i = next
    }
    return result.toString()
}

private const val CAPITAL_SIGMA = 0x03A3

/** Punctuation that is case-ignorable (Word_Break = MidLetter, MidNumLet or Single_Quote). */
private val CASE_IGNORABLE_PUNCTUATION = setOf(
    0x0027, 0x002E, 0x003A, 0x00B7, 0x0387, 0x055F, 0x05F4, 0x2018, 0x2019,
    0x2024, 0x2027, 0xFE13, 0xFE52, 0xFE55, 0xFF07, 0xFF0E, 0xFF1A,
)

private fun isCased(cp: Int): Boolean =
    Character.isUpperCase(cp) || Character.isLowerCase(cp) || Character.isTitleCase(cp)

private fun isCaseIgnorable(cp: Int): Boolean =
    when (Character.getType(cp).toByte()) {
        Character.NON_SPACING_MARK,
        Character.ENCLOSING_MARK,
        Character.FORMAT,
        Character.MODIFIER_LETTER,
        Character.MODIFIER_SYMBOL -> true
        else -> cp in CASE_IGNORABLE_PUNCTUATION
    }

/** Tells whether the sigma at [start, end) follows a cased letter and is not followed by one. */
private fun isFinalSigma(string: String, start: Int, end: Int): Boolean {
    var before = start
    var precededByCased = false
    while (before > 0) {
        val cp = string.codePointBefore(before)
        if (!isCaseIgnorable(cp)) {
            precededByCased = isCased(cp)
            break
        }
        before -= Character.charCount(cp)
    }
    if (!precededByCased) return false

    var after = end
    while (after < string.length) {
        val cp = string.codePointAt(after)
        if (!isCaseIgnorable(cp)) return !isCased(cp)
        after += Character.charCount(cp)
    }
    return true
}
