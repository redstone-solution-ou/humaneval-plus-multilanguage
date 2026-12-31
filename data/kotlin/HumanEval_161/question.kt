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
    TODO("not implemented")
}
