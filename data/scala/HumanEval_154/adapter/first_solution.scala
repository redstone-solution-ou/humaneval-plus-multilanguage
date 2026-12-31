object Solution {

  /** You are given two words. Returns `true` if the second word or any of its
    * rotations is a substring of the first word, and `false` otherwise.
    *
    * {{{
    * cycpatternCheck("abcd", "abd")      // false
    * cycpatternCheck("hello", "ell")     // true
    * cycpatternCheck("whassup", "psus")  // false
    * cycpatternCheck("abab", "baa")      // true
    * cycpatternCheck("efef", "eeff")     // false
    * cycpatternCheck("himenss", "simen") // true
    * }}}
    */
  def cycpatternCheck(a: String, b: String): Boolean =
    // The range includes b.length so that an empty word is still checked once.
    b.length <= a.length &&
      (0 to b.length).exists(i => a.contains(b.substring(i) + b.substring(0, i)))
}
