object Solution {

  /** Swaps the case of the letters of a string, or reverses the string if it has no letters.
    *
    * Each letter of `s` changes from lower case to upper case or vice versa, and every other
    * character stays as it is. If `s` contains no letters at all, the result is `s` reversed.
    *
    * The string can hold non-ASCII text. A character is a Unicode code point, not a byte or a
    * UTF-16 unit (`Char`), so a character above U+FFFF is never split.
    *
    * A letter is a code point for which `Character.isLetter` is true. A letter without an upper or
    * lower case form (for example '中') still counts as a letter, and stays as it is. Each letter is
    * converted on its own, independently of its neighbours and of the default locale, with the full
    * Unicode case mapping, which can give more than one character (for example "ß" becomes "SS").
    *
    * Examples:
    * {{{
    * solve("1234") == "4321"
    * solve("ab") == "AB"
    * solve("#a@C") == "#A@c"
    * }}}
    *
    * @param s the input string
    * @return the string with the case of its letters swapped, or reversed if it has no letters
    */
  def solve(s: String): String = {
    val codePoints = s.codePoints().toArray
    if (codePoints.exists(cp => Character.isLetter(cp))) codePoints.map(swapCase).mkString
    else {
      val reversed = codePoints.reverse
      new String(reversed, 0, reversed.length)
    }
  }

  private def swapCase(cp: Int): String = {
    val text = new String(Character.toChars(cp))
    if (!Character.isLetter(cp)) text
    else if (Character.isUpperCase(cp)) text.toLowerCase(java.util.Locale.ROOT)
    else if (Character.isLowerCase(cp)) text.toUpperCase(java.util.Locale.ROOT)
    else text
  }
}
