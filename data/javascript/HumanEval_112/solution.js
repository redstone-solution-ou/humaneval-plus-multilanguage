/**
 * Deletes from `s` every character that also appears in `c`, then checks
 * whether the resulting string is a palindrome.
 *
 * A string is called a palindrome if it reads the same backward as forward.
 *
 * @param {string} s - The string to delete characters from.
 * @param {string} c - The characters to delete.
 * @returns {[string, boolean]} A pair with the resulting string, and `true` if
 *   it is a palindrome or `false` if it is not.
 *
 * @example
 * reverseDelete("abcde", "ae"); // ["bcd", false]
 * reverseDelete("abcdef", "b"); // ["acdef", false]
 * reverseDelete("abcdedcba", "ab"); // ["cdedc", true]
 */
export function reverseDelete(s, c) {
  const removed = new Set(c);
  const kept = [...s].filter((ch) => !removed.has(ch));
  const result = kept.join("");
  const reversed = kept.reverse().join("");
  return [result, result === reversed];
}
