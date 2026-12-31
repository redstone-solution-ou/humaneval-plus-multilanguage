object Solution {

  /** Returns the word with the maximum number of unique characters.
    *
    * The list contains different words. If several words have the maximum number of
    * unique characters, returns the one that comes first in lexicographical order.
    *
    * {{{
    * findMax(List("name", "of", "string")) == "string"
    * findMax(List("name", "enam", "game")) == "enam"
    * findMax(List("aaaaaaa", "bb", "cc")) == "aaaaaaa"
    * }}}
    *
    * @param words the words to choose from
    * @return the word with the most unique characters
    */
  def findMax(words: List[String]): String =
    words.minBy(word => (-uniqueCharacters(word), word))

  private def uniqueCharacters(word: String): Long =
    word.codePoints().distinct().count()
}
