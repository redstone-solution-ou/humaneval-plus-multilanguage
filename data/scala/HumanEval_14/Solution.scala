object Solution {

  /** Returns all non-empty prefixes of the input string, from shortest to longest.
    *
    * A character is a Unicode code point, not a byte or a UTF-16 code unit:
    * a prefix never splits a surrogate pair.
    *
    * {{{
    * allPrefixes("abc") // List("a", "ab", "abc")
    * }}}
    */
  def allPrefixes(string: String): List[String] =
    string
      .codePoints()
      .toArray
      .toList
      .scanLeft(0)((end, codePoint) => end + Character.charCount(codePoint))
      .tail
      .map(end => string.substring(0, end))
}
