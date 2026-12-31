object Solution {

  /** Concatenates a list of strings into a single string.
    *
    * The strings may contain non-ASCII text. A character is a Unicode code point,
    * not a byte or a UTF-16 code unit; every character is kept unchanged and in order.
    *
    * {{{
    * concatenate(List()) == ""
    * concatenate(List("a", "b", "c")) == "abc"
    * }}}
    */
  def concatenate(strings: List[String]): String = strings.mkString
}
