/**
 * Replaces the spaces in [text] with underscores and dashes.
 *
 * Each run of more than 2 consecutive spaces is replaced with a single `-`.
 * Every other space is replaced with `_`, so a run of 2 spaces becomes `__`.
 *
 * A space is the character U+0020 only. All other characters stay unchanged.
 * The text can contain non-ASCII characters: a character is a Unicode code point,
 * not a byte or a UTF-16 unit.
 *
 * Examples:
 * ```
 * fixSpaces("Example") == "Example"
 * fixSpaces("Example 1") == "Example_1"
 * fixSpaces(" Example 2") == "_Example_2"
 * fixSpaces(" Example   3") == "_Example-3"
 * ```
 */
fun fixSpaces(text: String): String {
    return text.replace(Regex(" {3,}"), "-").replace(' ', '_')
}
