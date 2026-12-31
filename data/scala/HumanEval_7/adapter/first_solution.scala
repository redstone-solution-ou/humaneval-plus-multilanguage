object Solution {

  /** Filters a list of strings, keeping only those that contain the given substring.
    *
    * The order of the strings is preserved.
    *
    * {{{
    * filterBySubstring(List(), "a")
    * // List()
    * filterBySubstring(List("abc", "bacd", "cde", "array"), "a")
    * // List("abc", "bacd", "array")
    * }}}
    */
  def filterBySubstring(strings: List[String], substring: String): List[String] =
    strings.filter(_.contains(substring))
}
