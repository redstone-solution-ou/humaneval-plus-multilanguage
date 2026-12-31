object Solution {

  /** Checks if two words have the same characters.
    *
    * The number of occurrences and the order of the characters do not matter.
    *
    * {{{
    * >>> sameChars("eabcdzzzz", "dddzzzzzzzddeddabc")
    * true
    * >>> sameChars("abcd", "dddddddabc")
    * true
    * >>> sameChars("dddddddabc", "abcd")
    * true
    * >>> sameChars("eabcd", "dddddddabc")
    * false
    * >>> sameChars("abcd", "dddddddabce")
    * false
    * >>> sameChars("eabcdzzzz", "dddzzzzzzzddddabc")
    * false
    * }}}
    */
  def sameChars(s0: String, s1: String): Boolean =
    codePointSet(s0) == codePointSet(s1)

  private def codePointSet(s: String): Set[Int] =
    s.codePoints().toArray.toSet
}
