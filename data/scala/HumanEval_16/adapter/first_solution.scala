object Solution {

  /** Returns the number of distinct characters in `string`, regardless of case.
    *
    * A character is a Unicode code point, not a byte or a UTF-16 unit (`Char`): a
    * surrogate pair counts as one character. The string may hold non-ASCII text.
    *
    * To ignore case, count the distinct code points of the lowercase form of the whole
    * string, with the full Unicode lowercase mapping, independent of the locale.
    *
    * {{{
    * countDistinctCharacters("xyzXYZ") // 3L
    * countDistinctCharacters("Jerry")  // 4L
    * }}}
    */
  def countDistinctCharacters(string: String): Long =
    string.toLowerCase(java.util.Locale.ROOT).codePoints().distinct().count()
}
