object Solution {

  /** Replaces the spaces in `text`.
    *
    * Each space becomes an underscore (`_`), except that a run of more than 2
    * consecutive spaces is replaced as a whole with a single hyphen (`-`).
    *
    * The text may contain non-ASCII characters. A character is a Unicode code
    * point, not a byte or a UTF-16 unit. All characters other than the space
    * are kept unchanged.
    *
    * {{{
    * fixSpaces("Example")      // "Example"
    * fixSpaces("Example 1")    // "Example_1"
    * fixSpaces(" Example 2")   // "_Example_2"
    * fixSpaces(" Example   3") // "_Example-3"
    * }}}
    */
  def fixSpaces(text: String): String =
    text.replaceAll(" {3,}", "-").replace(' ', '_')
}
