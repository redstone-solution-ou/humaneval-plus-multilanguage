/**
 * Checks whether a string of brackets is correctly balanced.
 *
 * `brackets` is a string of "(" and ")".
 * Returns true if every opening bracket has a corresponding closing bracket.
 *
 * @param {string} brackets
 * @returns {boolean}
 *
 * @example
 * correctBracketing("("); // false
 * correctBracketing("()"); // true
 * correctBracketing("(()())"); // true
 * correctBracketing(")(()"); // false
 */
export function correctBracketing(brackets) {
  let depth = 0;
  for (const bracket of brackets) {
    if (bracket === "(") {
      depth += 1;
    } else if (bracket === ")") {
      depth -= 1;
      if (depth < 0) {
        return false;
      }
    }
  }
  return depth === 0;
}
