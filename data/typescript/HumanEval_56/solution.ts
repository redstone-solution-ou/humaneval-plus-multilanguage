/**
 * Checks whether a string of angle brackets is correctly balanced.
 *
 * `brackets` is a string of `"<"` and `">"`.
 *
 * @param brackets - The string of brackets to check.
 * @returns `true` if every opening bracket has a corresponding closing bracket,
 * and `false` otherwise.
 *
 * @example
 * correctBracketing("<"); // false
 * correctBracketing("<>"); // true
 * correctBracketing("<<><>>"); // true
 * correctBracketing("><<>"); // false
 */
export function correctBracketing(brackets: string): boolean {
  let depth = 0;
  for (const bracket of brackets) {
    if (bracket === "<") {
      depth++;
    } else if (bracket === ">") {
      depth--;
    }
    if (depth < 0) {
      return false;
    }
  }
  return depth === 0;
}
