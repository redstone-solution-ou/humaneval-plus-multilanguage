/**
 * Checks whether [fileName] is a valid file name.
 *
 * A file name is valid if and only if all the following conditions are met:
 * - It contains at most three digits (`'0'..'9'`).
 * - It contains exactly one dot (`'.'`).
 * - The substring before the dot is not empty, and it starts with a letter from
 *   the Latin alphabet (`'a'..'z'` and `'A'..'Z'`).
 * - The substring after the dot is one of `"txt"`, `"exe"` and `"dll"`.
 *
 * A character is a Unicode code point, not a byte or a UTF-16 unit.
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
    TODO("not implemented")
}
