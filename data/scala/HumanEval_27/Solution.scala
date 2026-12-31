import java.util.Locale

object Solution {

  /** Punctuation that is ignored when looking for the letters around a sigma. */
  private val ignorablePunctuation: Set[Int] = Set(
    0x0027, 0x002e, 0x003a, 0x00b7, 0x0387, 0x055f, 0x05f4, 0x2018, 0x2019,
    0x2024, 0x2027, 0xfe13, 0xfe52, 0xfe55, 0xff07, 0xff0e, 0xff1a
  )

  private def isCased(c: Int): Boolean =
    Character.isUpperCase(c) || Character.isLowerCase(c) || Character.isTitleCase(c)

  private def isCaseIgnorable(c: Int): Boolean = {
    val category = Character.getType(c)
    category == Character.NON_SPACING_MARK.toInt ||
    category == Character.ENCLOSING_MARK.toInt ||
    category == Character.FORMAT.toInt ||
    category == Character.MODIFIER_LETTER.toInt ||
    category == Character.MODIFIER_SYMBOL.toInt ||
    ignorablePunctuation.contains(c)
  }

  /** Whether the capital sigma at index i is at the end of a word. */
  private def isFinalSigma(chars: Array[Int], i: Int): Boolean = {
    var before = i - 1
    while (before >= 0 && isCaseIgnorable(chars(before))) before -= 1
    if (before < 0 || !isCased(chars(before))) false
    else {
      var after = i + 1
      while (after < chars.length && isCaseIgnorable(chars(after))) after += 1
      after == chars.length || !isCased(chars(after))
    }
  }

  /** For a given string, flips lowercase characters to uppercase and uppercase
    * characters to lowercase. All other characters are left unchanged.
    *
    * The string may contain non-ASCII text. A character is a Unicode code point,
    * not a byte or a UTF-16 unit. The full, locale-independent Unicode case
    * mappings apply, so one character can become several (`"ß"` becomes `"SS"`),
    * and a capital sigma at the end of a word becomes the final sigma `"ς"`.
    *
    * {{{
    * >>> flipCase("Hello")
    * "hELLO"
    * }}}
    */
  def flipCase(string: String): String =
    val chars = string.codePoints().toArray
    val result = new StringBuilder
    for (i <- chars.indices) {
      val c = chars(i)
      val text = new String(Character.toChars(c))
      if (c == 0x03a3) {
        result.append(Character.toChars(if (isFinalSigma(chars, i)) 0x03c2 else 0x03c3))
      } else if (Character.isUpperCase(c)) {
        result.append(text.toLowerCase(Locale.ROOT))
      } else if (Character.isLowerCase(c)) {
        result.append(text.toUpperCase(Locale.ROOT))
      } else {
        result.append(text)
      }
    }
    result.toString
}
