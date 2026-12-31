object Solution {

  private val vowels: Set[Char] = "aeiou".toSet

  private def countConsonants(word: String): Long =
    word.count(ch => !vowels.contains(ch.toLower)).toLong

  /** Returns all the words of the string `s` that contain exactly `n` consonants,
    * in the order in which these words appear in `s`.
    *
    * If the string `s` is empty, the result is an empty list.
    *
    * Note: you may assume that the input string contains only letters and spaces,
    * and that `n` is a natural number.
    *
    * Examples:
    * {{{
    * selectWords("Mary had a little lamb", 4L) // List("little")
    * selectWords("Mary had a little lamb", 3L) // List("Mary", "lamb")
    * selectWords("simple white space", 2L)     // List()
    * selectWords("Hello world", 4L)            // List("world")
    * selectWords("Uncle sam", 3L)              // List("Uncle")
    * }}}
    */
  def selectWords(s: String, n: Long): List[String] =
    s.split("\\s+").toList.filter(word => word.nonEmpty && countConsonants(word) == n)
}
