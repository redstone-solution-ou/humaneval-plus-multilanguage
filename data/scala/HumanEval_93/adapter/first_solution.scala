object Solution {

  private val Vowels: Set[Char] = "aeiouAEIOU".toSet

  private def swapCase(ch: Char): Char =
    if (ch.isUpper) ch.toLower
    else if (ch.isLower) ch.toUpper
    else ch

  private def shiftVowel(ch: Char): Char =
    if (Vowels.contains(ch)) (ch + 2).toChar else ch

  /** Encodes a message by swapping the case of all its letters and replacing
    * every vowel with the letter that appears 2 places ahead of that vowel in
    * the English alphabet.
    *
    * Assume that the message contains only letters and spaces; spaces are left
    * unchanged.
    *
    * {{{
    * encode("test")              // "TGST"
    * encode("This is a message") // "tHKS KS C MGSSCGG"
    * }}}
    *
    * @param message the message to encode
    * @return the encoded message
    */
  def encode(message: String): String =
    message.map(ch => shiftVowel(swapCase(ch)))
}
