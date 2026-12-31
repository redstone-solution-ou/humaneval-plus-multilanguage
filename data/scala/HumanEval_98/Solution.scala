object Solution {

  /** Counts the uppercase vowels (`A`, `E`, `I`, `O`, `U`) at even indices of `s`.
    *
    * Indices are zero-based.
    *
    * {{{
    * countUpper("aBCdEf")  // 1
    * countUpper("abcdefg") // 0
    * countUpper("dBBE")    // 0
    * }}}
    */
  def countUpper(s: String): Long =
    s.indices.by(2).count(i => isUpperVowel(s.charAt(i))).toLong

  private def isUpperVowel(c: Char): Boolean =
    "AEIOU".indexOf(c.toInt) >= 0
}
