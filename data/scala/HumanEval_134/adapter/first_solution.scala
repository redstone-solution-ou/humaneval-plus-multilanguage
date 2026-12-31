object Solution {

  private def isEnglishLetter(ch: Char): Boolean =
    (ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z')

  /** Returns `true` if the last character of the given string is an alphabetical
    * character (an English letter, `a` to `z` or `A` to `Z`) and is not a part of
    * a word, and `false` otherwise.
    *
    * Note: a "word" is a group of characters separated by spaces.
    *
    * Examples:
    * {{{
    * checkIfLastCharIsALetter("apple pie")   // false
    * checkIfLastCharIsALetter("apple pi e")  // true
    * checkIfLastCharIsALetter("apple pi e ") // false
    * checkIfLastCharIsALetter("")            // false
    * }}}
    */
  def checkIfLastCharIsALetter(txt: String): Boolean =
    txt.lastOption.exists(isEnglishLetter) &&
      (txt.length == 1 || txt.charAt(txt.length - 2) == ' ')
}
