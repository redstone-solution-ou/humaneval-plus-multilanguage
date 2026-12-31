object Solution {

  /** Given a string of space-separated lowercase letters, returns a map from the
    * most repeated letter to its number of occurrences.
    * If several letters share the highest count, all of them are returned.
    *
    * The letters are separated by the space character `' '`. An empty string
    * contains no letters, and gives an empty map.
    *
    * The string may contain non-ASCII text. A letter is a Unicode code point, not a
    * byte or a UTF-16 code unit, so each key of the map is a `String` that holds
    * one code point (which may take two `Char`s).
    *
    * Examples:
    * {{{
    * histogram("a b c") == Map("a" -> 1L, "b" -> 1L, "c" -> 1L)
    * histogram("a b b a") == Map("a" -> 2L, "b" -> 2L)
    * histogram("a b c a b") == Map("a" -> 2L, "b" -> 2L)
    * histogram("b b b b a") == Map("b" -> 4L)
    * histogram("") == Map.empty[String, Long]
    * }}}
    */
  def histogram(test: String): Map[String, Long] = {
    val counts: Map[String, Long] =
      test.split(' ').toList.filter(_.nonEmpty).groupMapReduce(identity)(_ => 1L)(_ + _)
    val highest = counts.values.maxOption.getOrElse(0L)
    counts.filter { case (_, count) => count == highest }
  }
}
