object Solution {

  /** You'll be given a string of words, and your task is to count the number
    * of boredoms. A boredom is a sentence that starts with the word "I".
    * Sentences are delimited by '.', '?' or '!'.
    *
    * For example:
    * {{{
    * isBored("Hello world") // 0L
    * isBored("The sky is blue. The sun is shining. I love this weather") // 1L
    * }}}
    */
  def isBored(s: String): Long =
    s.split("[.?!]").count(_.dropWhile(isSpace).startsWith("I ")).toLong

  /** The white space of Unicode, which surrounds a sentence. */
  private def isSpace(c: Char): Boolean =
    (c >= '\u0009' && c <= '\u000d') || (c >= '\u001c' && c <= '\u0020') || c == '\u0085' || c == '\u00a0' ||
      c == '\u1680' || (c >= '\u2000' && c <= '\u200a') || c == '\u2028' || c == '\u2029' || c == '\u202f' ||
      c == '\u205f' || c == '\u3000'
}
