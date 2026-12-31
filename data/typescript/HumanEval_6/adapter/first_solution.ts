/**
 * The input is a string that holds multiple groups of nested parentheses,
 * separated by spaces. For each group, returns the deepest level of nesting
 * of its parentheses.
 *
 * For example, `(()())` has a maximum of two levels of nesting, while
 * `((()))` has three.
 *
 * @param parenString - The groups of parentheses, separated by spaces.
 * @returns The maximum nesting depth of each group, in order.
 *
 * @example
 * ```ts
 * parseNestedParens("(()()) ((())) () ((())()())"); // [2, 3, 1, 3]
 * ```
 */
export function parseNestedParens(parenString: string): number[] {
  return parenString
    .split(" ")
    .filter((group) => group.length > 0)
    .map(maxDepth);
}

function maxDepth(group: string): number {
  let depth = 0;
  let deepest = 0;
  for (const char of group) {
    if (char === "(") {
      depth += 1;
      deepest = Math.max(deepest, depth);
    } else if (char === ")") {
      depth -= 1;
    }
  }
  return deepest;
}
