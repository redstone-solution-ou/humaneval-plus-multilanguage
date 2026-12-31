object Solution {

  /** Removes the strings of odd length from a list and returns the remaining
    * strings in sorted order.
    *
    * The result is sorted by ascending string length. Strings of the same
    * length are sorted alphabetically (by the natural ordering of `String`).
    * The list may contain duplicates, and they are kept in the result.
    *
    * {{{
    * sortedListSum(List("aa", "a", "aaa"))       // List("aa")
    * sortedListSum(List("ab", "a", "aaa", "cd")) // List("ab", "cd")
    * }}}
    *
    * @param words the strings to filter and sort
    * @return the strings of even length, sorted by length and then alphabetically
    */
  def sortedListSum(words: List[String]): List[String] =
    words.filter(_.length % 2 == 0).sortBy(word => (word.length, word))
}
