object Solution {

  /** Returns whichever of the two lists of strings has the smaller total number
    * of characters, summed over all the strings in the list.
    *
    * If both lists have the same total number of characters, returns the first list.
    *
    * The strings may contain non-ASCII text. A character is a Unicode code point,
    * not a byte or a UTF-16 code unit, so a character above U+FFFF counts as one.
    *
    * Examples:
    * {{{
    * totalMatch(List(), List()) == List()
    * totalMatch(List("hi", "admin"), List("hI", "Hi")) == List("hI", "Hi")
    * totalMatch(List("hi", "admin"), List("hi", "hi", "admin", "project")) == List("hi", "admin")
    * totalMatch(List("hi", "admin"), List("hI", "hi", "hi")) == List("hI", "hi", "hi")
    * totalMatch(List("4"), List("1", "2", "3", "4", "5")) == List("4")
    * }}}
    */
  def totalMatch(lst1: List[String], lst2: List[String]): List[String] =
    if (totalChars(lst1) <= totalChars(lst2)) lst1 else lst2

  private def totalChars(strings: List[String]): Long =
    strings.map(s => s.codePointCount(0, s.length).toLong).sum
}
