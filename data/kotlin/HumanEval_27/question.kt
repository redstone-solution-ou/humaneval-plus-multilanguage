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
    TODO("not implemented")
}
