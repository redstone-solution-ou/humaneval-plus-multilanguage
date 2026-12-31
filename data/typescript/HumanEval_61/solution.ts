/**
 * Checks whether a string of brackets is correctly balanced.
 *
 * @param brackets - A string of `"("` and `")"`.
 * @returns `true` if every opening bracket has a corresponding closing bracket,
 * `false` otherwise.
 *
 * @example
 * correctBracketing("("); // false
 * correctBracketing("()"); // true
 * correctBracketing("(()())"); // true
 * correctBracketing(")(()"); // false
 */
export function correctBracketing(brackets: string): boolean {
  let depth = 0;
  for (const bracket of brackets) {
    if (bracket === "(") {
      depth++;
    } else if (bracket === ")") {
      depth--;
      if (depth < 0) {
        return false;
      }
    }
  }
  return depth === 0;
}
