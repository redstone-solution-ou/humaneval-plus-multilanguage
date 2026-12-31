object Solution {

  /** Filters a list of strings, keeping only the ones that start with the given prefix.
    *
    * The kept strings stay in their original order, and duplicates are preserved.
    * The strings may contain non-ASCII text: a character is a Unicode code point,
    * not a byte or a UTF-16 code unit.
    *
    * {{{
    * filterByPrefix(List(), "a")
    * // List()
    * filterByPrefix(List("abc", "bcd", "cde", "array"), "a")
    * // List("abc", "array")
    * }}}
    *
    * @param strings the strings to filter
    * @param prefix  the prefix that a string must start with to be kept
    * @return the strings that start with `prefix`
    */
  def filterByPrefix(strings: List[String], prefix: String): List[String] =
    strings.filter(_.startsWith(prefix))
}
