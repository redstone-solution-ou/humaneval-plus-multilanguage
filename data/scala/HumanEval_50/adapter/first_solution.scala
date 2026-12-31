object Solution {

  /** Returns the encoded string, obtained by shifting every character by 5 in the alphabet.
    *
    * A character is a Unicode code point. Each code point `cp` becomes the lowercase
    * letter at position `(cp + 5 - 'a') mod 26` of the alphabet (`'a'` is at position 0).
    */
  def encodeShift(s: String): String =
    s.codePoints.toArray
      .map(cp => (Math.floorMod(cp + 5 - 'a', 26) + 'a').toChar)
      .mkString

  /** Takes a string encoded with [[encodeShift]] and returns the decoded string.
    *
    * A character is a Unicode code point, not a byte or a UTF-16 unit. The input may also
    * hold characters outside `'a'` to `'z'`, including non-ASCII ones. The same rule applies
    * to all of them: each code point `cp` becomes the lowercase letter at position
    * `(cp - 5 - 'a') mod 26` of the alphabet, where `'a'` is at position 0 and the result
    * of `mod` is always in the range 0 to 25. So the result has exactly one letter for
    * each code point of the input.
    *
    * {{{
    * decodeShift("fgh")        // "abc"
    * decodeShift("clknfxdnox") // "xgfiasyijs"
    * decodeShift("é")          // "b"
    * }}}
    */
  def decodeShift(s: String): String =
    s.codePoints.toArray
      .map(cp => (Math.floorMod(cp - 5 - 'a', 26) + 'a').toChar)
      .mkString
}
