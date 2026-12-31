object Solution {

  private def isSpace(c: Char): Boolean =
    c.isWhitespace || c.isSpaceChar || c == '\u0085'

  private def words(txt: String): List[String] =
    txt
      .map(c => if (isSpace(c)) ' ' else c)
      .split(' ')
      .filter(_.nonEmpty)
      .toList

  /** Splits a string of words into a list of words.
    *
    *   - If the text contains whitespace (a space, a tab, a newline or a carriage
    *     return), returns `Right` with the words of the text split on whitespace:
    *     consecutive whitespace counts as one separator, and the list contains no
    *     empty string.
    *   - Otherwise, if the text contains a comma, returns `Right` with the parts of
    *     the text split on commas `','`: consecutive commas count as one separator,
    *     and the list contains no empty string.
    *   - Otherwise, returns `Left` with the number of lower-case letters that have an
    *     odd position in the alphabet, where `'a'` is at position 0, `'b'` is at
    *     position 1, ... and `'z'` is at position 25.
    *
    * Examples:
    * {{{
    * splitWords("Hello world!") == Right(List("Hello", "world!"))
    * splitWords("Hello,world!") == Right(List("Hello", "world!"))
    * splitWords("abcdef") == Left(3L)
    * }}}
    */
  def splitWords(txt: String): Either[Long, List[String]] =
    if (txt.exists(c => c == ' ' || c == '\n' || c == '\r' || c == '\t')) Right(words(txt))
    else if (txt.contains(',')) Right(txt.split(',').filter(_.nonEmpty).toList)
    else Left(txt.count(c => c >= 'a' && c <= 'z' && (c - 'a') % 2 == 1).toLong)
}
