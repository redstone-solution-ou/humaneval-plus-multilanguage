object Solution {

  private val vowels: Set[Char] = "aeiouAEIOU".toSet

  /** Returns `text` with all vowels removed.
    *
    * The vowels are `a`, `e`, `i`, `o` and `u`, in lower case and in upper case.
    * All other characters are kept, in their original order.
    *
    * {{{
    * removeVowels("")                 // ""
    * removeVowels("abcdef\nghijklm")  // "bcdf\nghjklm"
    * removeVowels("abcdef")           // "bcdf"
    * removeVowels("aaaaa")            // ""
    * removeVowels("aaBAA")            // "B"
    * removeVowels("zbcd")             // "zbcd"
    * }}}
    */
  def removeVowels(text: String): String =
    text.filterNot(vowels.contains)
}
