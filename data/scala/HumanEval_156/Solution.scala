object Solution {

  private val numerals: List[(Long, String)] = List(
    1000L -> "m",
    900L -> "cm",
    500L -> "d",
    400L -> "cd",
    100L -> "c",
    90L -> "xc",
    50L -> "l",
    40L -> "xl",
    10L -> "x",
    9L -> "ix",
    5L -> "v",
    4L -> "iv",
    1L -> "i"
  )

  /** Converts a positive integer to its Roman numeral equivalent, in lowercase.
    *
    * Restrictions: 1 <= number <= 1000
    *
    * Examples:
    * {{{
    * intToMiniRoman(19L)  // "xix"
    * intToMiniRoman(152L) // "clii"
    * intToMiniRoman(426L) // "cdxxvi"
    * }}}
    *
    * @param number the integer to convert, between 1 and 1000 inclusive
    * @return the Roman numeral of `number`, in lowercase
    */
  def intToMiniRoman(number: Long): String = {
    val sb = new StringBuilder
    var remaining = number
    for ((value, numeral) <- numerals) {
      while (remaining >= value) {
        sb.append(numeral)
        remaining -= value
      }
    }
    sb.toString
  }
}
