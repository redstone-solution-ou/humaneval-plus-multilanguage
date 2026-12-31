object Solution {

  private def isSpace(c: Char): Boolean =
    c.isWhitespace || c.isSpaceChar || c == '\u0085'

  private def words(txt: String, isSeparator: Char => Boolean): List[String] =
    txt
      .map(c => if (isSeparator(c)) ' ' else c)
      .split(' ')
      .filter(_.nonEmpty)
      .toList

  /** Splits a string of words into a list of words.
    *
    *   - If the text contains a space, returns `Right` with the words of the text
    *     split on whitespace.
    *   - Otherwise, if the text contains a comma, returns `Right` with the words of
    *     the text split on commas `','` (any other whitespace, such as a newline,
    *     also separates words here).
    *   - Otherwise, returns `Left` with the number of lower-case letters that have an
    *     odd position in the alphabet, where `'a'` is at position 0, `'b'` is at
    *     position 1, ... and `'z'` is at position 25.
    *
    * Consecutive separators count as one, and the list never contains empty strings.
    *
    * Examples:
    * {{{
    * splitWords("Hello world!") == Right(List("Hello", "world!"))
    * splitWords("Hello,world!") == Right(List("Hello", "world!"))
    * splitWords("abcdef") == Left(3L)
    * }}}
    */
  def splitWords(txt: String): Either[Long, List[String]] =
    if (txt.contains(' ')) Right(words(txt, isSpace))
    else if (txt.contains(',')) Right(words(txt, c => c == ',' || isSpace(c)))
    else Left(txt.count(c => c >= 'a' && c <= 'z' && (c - 'a') % 2 == 1).toLong)
}
