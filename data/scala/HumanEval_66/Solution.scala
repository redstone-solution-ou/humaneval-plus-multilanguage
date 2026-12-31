object Solution {

  /** Returns the sum of the ASCII codes of the uppercase characters in `s`.
    *
    * All other characters are ignored; the sum is 0 if there are no uppercase characters.
    *
    * Examples:
    * {{{
    * digitSum("")        // 0
    * digitSum("abAB")    // 131
    * digitSum("abcCd")   // 67
    * digitSum("helloE")  // 69
    * digitSum("woArBld") // 131
    * digitSum("aAaaaXa") // 153
    * }}}
    *
    * @param s the input string
    * @return the sum of the codes of the uppercase characters
    */
  def digitSum(s: String): Long =
    s.codePoints().filter(c => Character.isUpperCase(c)).asLongStream().sum()
}
