/**
 * Returns `true` if the last character of [text] is an alphabetical character
 * (`a`-`z` or `A`-`Z`) and is not a part of a word, and `false` otherwise.
 *
 * Note: a "word" is a group of characters separated by spaces.
 *
 * Examples:
 * ```
 * checkIfLastCharIsALetter("apple pie")   // false
 * checkIfLastCharIsALetter("apple pi e")  // true
 * checkIfLastCharIsALetter("apple pi e ") // false
 * checkIfLastCharIsALetter("")            // false
 * ```
 */
fun checkIfLastCharIsALetter(text: String): Boolean {
    val lastGroup = text.substringAfterLast(' ')
    return lastGroup.length == 1 && lastGroup[0].isAsciiLetter()
}

private fun Char.isAsciiLetter(): Boolean = this in 'a'..'z' || this in 'A'..'Z'
