/** Tests whether the characters from index `start` to the end form a palindrome. */
function isPalindromeFrom(chars: readonly string[], start: number): boolean {
  let left = start;
  let right = chars.length - 1;
  while (left < right) {
    if (chars[left] !== chars[right]) {
      return false;
    }
    left++;
    right--;
  }
  return true;
}

/**
 * Finds the shortest palindrome that begins with the supplied string.
 *
 * The idea of the algorithm is simple:
 * - Find the longest suffix of the supplied string that is a palindrome.
 * - Append to the end of the string the reverse of the prefix that comes
 *   before the palindromic suffix.
 *
 * @example
 * makePalindrome(""); // ""
 * makePalindrome("cat"); // "catac"
 * makePalindrome("cata"); // "catac"
 */
export function makePalindrome(text: string): string {
  const chars = Array.from(text);
  let start = 0;
  while (!isPalindromeFrom(chars, start)) {
    start++;
  }
  return text + chars.slice(0, start).reverse().join("");
}
