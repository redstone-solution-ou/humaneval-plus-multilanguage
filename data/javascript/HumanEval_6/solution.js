/**
 * The input is a string that contains multiple groups of nested parentheses,
 * separated by spaces. For each group, return the deepest level of nesting
 * of its parentheses.
 *
 * For example, `(()())` has a maximum of two levels of nesting, while
 * `((()))` has three.
 *
 * @example
 * parseNestedParens("(()()) ((())) () ((())()())");
 * // => [2, 3, 1, 3]
 *
 * @param {string} parenString - Groups of parentheses separated by spaces.
 * @returns {number[]} The maximum nesting depth of each group, in order.
 */
export function parseNestedParens(parenString) {
  return parenString
    .split(" ")
    .filter((group) => group.length > 0)
    .map(maxDepth);
}

function maxDepth(group) {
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
