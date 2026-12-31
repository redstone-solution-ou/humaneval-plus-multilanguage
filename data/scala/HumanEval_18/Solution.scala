object Solution {

  /** Finds how many times a given substring can be found in the original string.
    * Overlapping occurrences are counted.
    *
    * {{{
    * howManyTimes("", "a")     // 0L
    * howManyTimes("aaa", "a")  // 3L
    * howManyTimes("aaaa", "aa") // 3L
    * }}}
    */
  def howManyTimes(string: String, substring: String): Long =
    (0 to string.length - substring.length)
      .count(i => string.startsWith(substring, i))
      .toLong
}
