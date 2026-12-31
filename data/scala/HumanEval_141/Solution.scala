object Solution {

  private val validExtensions = Set("txt", "exe", "dll")

  private def isDigit(c: Char): Boolean = c >= '0' && c <= '9'

  private def isLatinLetter(c: Char): Boolean = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')

  /** Checks whether a string is a valid file name.
    *
    * Returns `"Yes"` if the file name is valid, and `"No"` otherwise.
    *
    * A file name is valid if and only if all the following conditions are met:
    *
    *   - It contains no more than three digits (`'0'` to `'9'`).
    *   - It contains exactly one dot (`'.'`).
    *   - The substring before the dot is not empty, and it starts with a letter of the Latin
    *     alphabet (`'a'` to `'z'` or `'A'` to `'Z'`).
    *   - The substring after the dot is one of `"txt"`, `"exe"` and `"dll"`.
    *
    * The file name may contain non-ASCII text. A character is a Unicode code point, not a byte or
    * a UTF-16 code unit. Only the ASCII digits count as digits, and only the
    * ASCII letters count as letters at the start of the name: a letter with an accent does not.
    *
    * Examples:
    * {{{
    * fileNameCheck("example.txt")  // "Yes"
    * fileNameCheck("1example.dll") // "No" (the name should start with a Latin letter)
    * }}}
    *
    * @param fileName the file name to check
    * @return `"Yes"` if the file name is valid, `"No"` otherwise
    */
  def fileNameCheck(fileName: String): String = {
    // The dot and the digits are ASCII, and no UTF-16 surrogate equals an ASCII character, so a
    // scan of the UTF-16 units finds them. The same holds for the ASCII first letter.
    val dot = fileName.indexOf('.')
    val valid =
      dot > 0 &&
        fileName.lastIndexOf('.') == dot &&
        isLatinLetter(fileName.charAt(0)) &&
        validExtensions.contains(fileName.substring(dot + 1)) &&
        fileName.count(isDigit) <= 3
    if (valid) "Yes" else "No"
  }
}
