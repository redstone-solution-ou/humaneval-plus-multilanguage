object Solution {

  /** Returns an ordered version of the given string.
    *
    * In the ordered version, every word (words are separated by spaces) is replaced by a new word
    * in which all the characters are arranged in ascending order based on ASCII value.
    *
    * Note: the order of the words and the blank spaces in the sentence must be kept.
    *
    * For example:
    * {{{
    * antiShuffle("Hi")             // returns "Hi"
    * antiShuffle("hello")          // returns "ehllo"
    * antiShuffle("Hello World!!!") // returns "Hello !!!Wdlor"
    * }}}
    */
  def antiShuffle(s: String): String =
    // The limit -1 keeps the trailing empty words, and so the trailing spaces.
    s.split(" ", -1).map(sortWord).mkString(" ")

  private def sortWord(word: String): String = {
    val codePoints = word.codePoints().sorted().toArray
    new String(codePoints, 0, codePoints.length)
  }
}
