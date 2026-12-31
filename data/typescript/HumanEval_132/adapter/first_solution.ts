/**
 * Takes a string that contains only square brackets.
 *
 * Returns `true` if and only if there is a valid subsequence of brackets
 * in which at least one bracket is nested.
 *
 * @example
 * isNested("[[]]"); // true
 * isNested("[]]]]]]][[[[[]"); // false
 * isNested("[][]"); // false
 * isNested("[]"); // false
 * isNested("[[][]]"); // true
 * isNested("[[]][["); // true
 */
export function isNested(brackets: string): boolean {
  // A nested valid subsequence exists exactly when "[[]]" is a subsequence.
  const pattern = "[[]]";
  let matched = 0;
  for (const bracket of brackets) {
    if (bracket === pattern[matched]) {
      matched++;
      if (matched === pattern.length) {
        return true;
      }
    }
  }
  return false;
}
