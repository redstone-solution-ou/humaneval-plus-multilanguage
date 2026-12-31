object Solution {

  /** Returns the words of a sentence whose lengths are prime numbers.
    *
    * The sentence contains some words separated by a space. The result holds
    * the selected words, separated by a single space, in the same order as in
    * the original sentence.
    *
    * Constraints:
    *   - `1 <= sentence.length <= 100`
    *   - `sentence` contains only letters (and the spaces between the words)
    *
    * {{{
    * wordsInSentence("This is a test")        // "is"
    * wordsInSentence("lets go for swimming")  // "go for"
    * }}}
    *
    * @param sentence the words, separated by a space
    * @return the words of prime length, joined with a space
    */
  def wordsInSentence(sentence: String): String =
    sentence.split("\\s+").filter(word => isPrime(word.length)).mkString(" ")

  private def isPrime(n: Int): Boolean =
    n >= 2 && Iterator.from(2).takeWhile(d => d * d <= n).forall(d => n % d != 0)
}
