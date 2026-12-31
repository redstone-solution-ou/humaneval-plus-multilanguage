/**
 * Checks if the given string is a palindrome.
 *
 * The string is compared character by character, where a character is a
 * Unicode code point.
 *
 * @param {string} text
 * @returns {boolean}
 *
 * @example
 * isPalindrome(""); // true
 * isPalindrome("aba"); // true
 * isPalindrome("aaaaa"); // true
 * isPalindrome("zbcd"); // false
 */
export function isPalindrome(text) {
  const chars = [...text];
  for (let i = 0, j = chars.length - 1; i < j; i++, j--) {
    if (chars[i] !== chars[j]) {
      return false;
    }
  }
  return true;
}
