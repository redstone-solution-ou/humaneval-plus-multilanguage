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
    s.split("""(?U)[.?!][\s\x1c-\x1f]*""").count(_.startsWith("I ")).toLong
}
