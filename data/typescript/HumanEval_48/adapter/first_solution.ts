/**
 * Checks whether the given string is a palindrome, that is, whether its
 * characters (Unicode code points) read the same forwards and backwards.
 *
 * @example
 * isPalindrome(""); // true
 * isPalindrome("aba"); // true
 * isPalindrome("aaaaa"); // true
 * isPalindrome("zbcd"); // false
 */
export function isPalindrome(text: string): boolean {
  const chars = Array.from(text);
  for (let i = 0, j = chars.length - 1; i < j; i++, j--) {
    if (chars[i] !== chars[j]) {
      return false;
    }
  }
  return true;
}
