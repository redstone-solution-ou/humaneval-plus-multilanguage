object Solution {

  private def isSeparator(ch: Char): Boolean =
    ch == ',' || Character.isWhitespace(ch) || Character.isSpaceChar(ch) || ch.toInt == 0x85

  /** Splits a string of words separated by commas or spaces into its words.
    *
    * Any whitespace character counts as a space. Consecutive separators, and
    * separators at the start or the end of the string, produce no empty words.
    *
    * For example:
    * {{{
    * wordsString("Hi, my name is John") == List("Hi", "my", "name", "is", "John")
    * wordsString("One, two, three, four, five, six") == List("One", "two", "three", "four", "five", "six")
    * }}}
    *
    * @param s the string of words
    * @return the words, in their order in the string
    */
  def wordsString(s: String): List[String] =
    s.map(ch => if (isSeparator(ch)) ' ' else ch)
      .split(' ')
      .filter(_.nonEmpty)
      .toList
}
