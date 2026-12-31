function isBalanced(text: string): boolean {
  let depth = 0;
  for (const char of text) {
    depth += char === "(" ? 1 : -1;
    if (depth < 0) {
      return false;
    }
  }
  return depth === 0;
}

/**
 * You are given an array of two strings, both consisting only of open
 * parentheses `(` and close parentheses `)`.
 *
 * Your job is to check whether it is possible to concatenate the two strings
 * in some order so that the resulting string is good.
 *
 * A string is considered good if and only if all of its parentheses are
 * balanced. For example, the string `(())()` is good, while the string `())`
 * is not.
 *
 * @param parts - the two strings to concatenate
 * @returns `"Yes"` if there is a way to make a good string, `"No"` otherwise
 *
 * @example
 * matchParens(["()(", ")"]); // "Yes"
 * matchParens([")", ")"]); // "No"
 */
export function matchParens(parts: readonly string[]): "Yes" | "No" {
  const forward = parts.join("");
  const backward = [...parts].reverse().join("");
  return isBalanced(forward) || isBalanced(backward) ? "Yes" : "No";
}
