/**
 * Takes a string that contains only square brackets, and returns true if and
 * only if there is a valid subsequence of brackets in which at least one
 * bracket is nested.
 *
 * @example
 * isNested("[[]]"); // true
 * isNested("[]]]]]]][[[[[]"); // false
 * isNested("[][]"); // false
 * isNested("[]"); // false
 * isNested("[[][]]"); // true
 * isNested("[[]][["); // true
 *
 * @param {string} string - A string of "[" and "]" characters.
 * @returns {boolean} Whether a valid subsequence has a nested bracket.
 */
export function isNested(string) {
  // A nested subsequence "[[]]" exists when the second "[" comes before the
  // second-to-last "]".
  const firstOpen = string.indexOf("[");
  if (firstOpen === -1) return false;
  const secondOpen = string.indexOf("[", firstOpen + 1);
  if (secondOpen === -1) return false;
  const lastClose = string.lastIndexOf("]");
  if (lastClose <= 0) return false;
  const secondLastClose = string.lastIndexOf("]", lastClose - 1);
  return secondLastClose > secondOpen;
}
