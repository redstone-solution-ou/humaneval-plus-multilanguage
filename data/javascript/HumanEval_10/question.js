/**
 * Tests whether the given string is a palindrome.
 *
 * @param {string} string
 * @returns {boolean}
 */
function isPalindrome(string) {
  return string === [...string].reverse().join("");
}

/**
 * Finds the shortest palindrome that begins with the supplied string.
 *
 * The idea of the algorithm is simple:
 * - Find the longest suffix of the supplied string that is a palindrome.
 * - Append to the end of the string the reverse of the prefix that comes
 *   before the palindromic suffix.
 *
 * Characters are Unicode code points, as in string iteration.
 *
 * @param {string} string
 * @returns {string}
 *
 * @example
 * makePalindrome(""); // ""
 *
 * @example
 * makePalindrome("cat"); // "catac"
 *
 * @example
 * makePalindrome("cata"); // "catac"
 */
export function makePalindrome(string) {
  throw new Error("not implemented");
}
