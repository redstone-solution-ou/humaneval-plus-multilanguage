object Solution {

  /** Checks whether the string `s` is happy.
    *
    * A string is happy if its length is at least 3 and every 3 consecutive
    * letters are distinct.
    *
    * For example:
    * {{{
    * isHappy("a")    // false
    * isHappy("aa")   // false
    * isHappy("abcd") // true
    * isHappy("aabb") // false
    * isHappy("adb")  // true
    * isHappy("xyy")  // false
    * }}}
    */
  def isHappy(s: String): Boolean = {
    val letters = s.codePoints().toArray
    letters.length >= 3 && (0 until letters.length - 2).forall { i =>
      letters(i) != letters(i + 1) &&
      letters(i + 1) != letters(i + 2) &&
      letters(i) != letters(i + 2)
    }
  }
}
