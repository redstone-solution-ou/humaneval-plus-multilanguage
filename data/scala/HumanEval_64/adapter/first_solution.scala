object Solution {

  private def isVowel(c: Char): Boolean = "aeiouAEIOU".indexOf(c.toInt) >= 0

  /** Counts the vowels in a string that represents a word.
    *
    * The vowels are 'a', 'e', 'i', 'o' and 'u', in lower case or upper case.
    * Here, 'y' is also a vowel, but only when it is at the end of the given word.
    *
    * {{{
    * vowelsCount("abcde") // 2
    * vowelsCount("ACEDY") // 3
    * }}}
    *
    * @param s the word
    * @return the number of vowels in the word
    */
  def vowelsCount(s: String): Long = {
    val finalY = if (s.endsWith("y") || s.endsWith("Y")) 1L else 0L
    s.count(isVowel).toLong + finalY
  }
}
