/**
 * Returns the number of distinct characters in [string], regardless of case.
 *
 * A character is a Unicode code point, not a byte or a UTF-16 unit: a surrogate pair counts as
 * one character. To ignore case, the characters are those of the whole string converted to
 * lowercase with the locale-independent Unicode mapping (as [String.lowercase] does).
 *
 * Examples:
 * ```
 * countDistinctCharacters("xyzXYZ") // 3
 * countDistinctCharacters("Jerry") // 4
 * ```
 */
fun countDistinctCharacters(string: String): Long {
    return string.lowercase().codePoints().distinct().count()
}
