object Solution {

  /** Encrypts a string by rotating the alphabet.
    *
    * The alphabet is rotated so that each letter shifts down by two multiplied
    * by two places (four places), wrapping around from 'z' to 'a'.
    * Only the lowercase letters 'a' to 'z' are shifted; every other character
    * is left unchanged.
    *
    * {{{
    * encrypt("hi")        // "lm"
    * encrypt("asdfghjkl") // "ewhjklnop"
    * encrypt("gf")        // "kj"
    * encrypt("et")        // "ix"
    * }}}
    *
    * @param s the string to encrypt
    * @return the encrypted string
    */
  def encrypt(s: String): String =
    s.map(shift)

  private def shift(c: Char): Char =
    if (c >= 'a' && c <= 'z') ('a' + (c - 'a' + 2 * 2) % 26).toChar
    else c
}
