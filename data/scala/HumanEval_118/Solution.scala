object Solution {

  private def isVowel(c: Char): Boolean = "aeiouAEIOU".indexOf(c) >= 0

  /** Finds the vowel closest to the right end of `word` that stands directly
    * between two consonants (case sensitive).
    *
    * Vowels at the beginning and at the end of the word do not count. Returns
    * the vowel as a one-character string, or the empty string if no vowel
    * meets the above condition.
    *
    * You may assume that `word` contains English letters only.
    *
    * {{{
    * getClosestVowel("yogurt") // "u"
    * getClosestVowel("FULL")   // "U"
    * getClosestVowel("quick")  // ""
    * getClosestVowel("ab")     // ""
    * }}}
    */
  def getClosestVowel(word: String): String =
    (word.length - 2 to 1 by -1)
      .find(i => isVowel(word(i)) && !isVowel(word(i - 1)) && !isVowel(word(i + 1)))
      .map(i => word(i).toString)
      .getOrElse("")
}
