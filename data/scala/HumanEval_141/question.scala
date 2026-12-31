object Solution {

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
    * A character is a Unicode code point, not a byte or a UTF-16 code unit.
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
  def fileNameCheck(fileName: String): String = ???
}
