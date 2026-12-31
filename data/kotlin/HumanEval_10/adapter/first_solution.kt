/** Tests whether the given string is a palindrome. */
fun isPalindrome(string: String): Boolean = string == string.reversed()

/**
 * Finds the shortest palindrome that begins with the supplied string.
 *
 * The idea of the algorithm is simple:
 * - Find the longest suffix of the supplied string that is a palindrome.
 * - Append to the end of the string the reverse of the prefix that comes before the palindromic suffix.
 *
 * Examples:
 * ```
 * makePalindrome("") == ""
 * makePalindrome("cat") == "catac"
 * makePalindrome("cata") == "catac"
 * ```
 */
fun makePalindrome(string: String): String {
    // The empty suffix is a palindrome, so a match always exists.
    val suffixStart = (0..string.length).first { isPalindrome(string.substring(it)) }
    return string + string.substring(0, suffixStart).reversed()
}
