object Solution {

  /** Deletes from `s` every character that occurs in `c`, then checks whether
    * the remaining string is a palindrome.
    *
    * A string is a palindrome if it reads the same backward as forward.
    * A character is a full Unicode code point.
    *
    * {{{
    * reverseDelete("abcde", "ae")     // ("bcd", false)
    * reverseDelete("abcdef", "b")     // ("acdef", false)
    * reverseDelete("abcdedcba", "ab") // ("cdedc", true)
    * }}}
    *
    * @param s the string to delete characters from
    * @param c the characters to delete
    * @return the remaining string, and whether it is a palindrome
    */
  def reverseDelete(s: String, c: String): (String, Boolean) = {
    val deleted: Set[Int] = c.codePoints().toArray.toSet
    val kept: Array[Int] = s.codePoints().toArray.filterNot(p => deleted.contains(p))
    (new String(kept, 0, kept.length), kept.sameElements(kept.reverse))
  }
}
