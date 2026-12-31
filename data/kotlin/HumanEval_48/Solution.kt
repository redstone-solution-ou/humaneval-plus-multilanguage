/**
 * Checks if the given string is a palindrome.
 *
 * Examples:
 * ```
 * isPalindrome("")      // true
 * isPalindrome("aba")   // true
 * isPalindrome("aaaaa") // true
 * isPalindrome("zbcd")  // false
 * ```
 */
fun isPalindrome(text: String): Boolean {
    return text == text.reversed()
}
