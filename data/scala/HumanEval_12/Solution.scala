object Solution {

  /** Returns the longest string of a list.
    *
    * If several strings share the greatest length, the first of them is returned.
    * If the list is empty, the result is `None`.
    *
    * The length of a string is its number of Unicode code points, not its number
    * of bytes or of UTF-16 units (`Char` values). The strings may hold non-ASCII
    * text, including characters above U+FFFF.
    *
    * {{{
    * longest(List())                 // None
    * longest(List("a", "b", "c"))    // Some("a")
    * longest(List("a", "bb", "ccc")) // Some("ccc")
    * }}}
    *
    * @param strings the strings to compare
    * @return the first string of the greatest length, or `None` for an empty list
    */
  def longest(strings: List[String]): Option[String] =
    strings.maxByOption(s => s.codePointCount(0, s.length))
}
