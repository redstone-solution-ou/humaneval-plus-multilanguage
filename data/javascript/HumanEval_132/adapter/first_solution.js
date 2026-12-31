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
  // A nested bracket exists exactly when "[[]]" is a subsequence.
  const pattern = "[[]]";
  let matched = 0;
  for (const char of string) {
    if (char === pattern[matched]) {
      matched += 1;
      if (matched === pattern.length) {
        return true;
      }
    }
  }
  return false;
}
