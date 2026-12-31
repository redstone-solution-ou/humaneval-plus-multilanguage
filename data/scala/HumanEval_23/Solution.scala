object Solution {

  /** Returns the length of the given string.
    *
    * The length is the number of characters, where a character is a Unicode
    * code point, not a byte or a UTF-16 unit (`Char`).
    *
    * {{{
    * strlen("")    // 0L
    * strlen("abc") // 3L
    * }}}
    */
  def strlen(string: String): Long =
    string.codePointCount(0, string.length).toLong
}
