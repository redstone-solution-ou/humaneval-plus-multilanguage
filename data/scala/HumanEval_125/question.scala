object Solution {

  /** Splits a string of words into a list of words.
    *
    *   - If the text contains whitespace, returns `Right` with the words of the
    *     text split on whitespace.
    *   - Otherwise, if the text contains a comma, returns `Right` with the words of
    *     the text split on commas `','`.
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
    ???
}
