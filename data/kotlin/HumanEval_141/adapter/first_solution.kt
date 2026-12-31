/**
 * Checks whether [fileName] is a valid file name.
 *
 * A file name is valid if and only if all the following conditions are met:
 * - It contains at most three digits (`'0'..'9'`).
 * - It contains exactly one dot (`'.'`).
 * - The substring before the dot is not empty, and it starts with a letter of the
 *   Latin alphabet (`'a'..'z'` or `'A'..'Z'`).
 * - The substring after the dot is one of `"txt"`, `"exe"` and `"dll"`.
 *
 * The name can contain non-ASCII text. A character is a Unicode code point, not a byte
 * or a UTF-16 unit. Only the ASCII digits and letters listed above count as digits
 * and Latin letters.
 *
 * Examples:
 * ```
 * fileNameCheck("example.txt")  // "Yes"
 * fileNameCheck("1example.dll") // "No" (the name should start with a Latin letter)
 * ```
 *
 * @return `"Yes"` if the file name is valid, `"No"` otherwise.
 */
fun fileNameCheck(fileName: String): String {
    val parts = fileName.split('.')
    if (parts.size != 2) return "No"
    val (stem, extension) = parts
    val first = stem.firstOrNull() ?: return "No"
    val valid = (first in 'a'..'z' || first in 'A'..'Z') &&
        extension in setOf("txt", "exe", "dll") &&
        fileName.count { it in '0'..'9' } <= 3
    return if (valid) "Yes" else "No"
}
