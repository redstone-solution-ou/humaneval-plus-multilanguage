/**
 * You are given an array of two strings; both strings consist only of open
 * parentheses '(' and close parentheses ')'.
 * Check whether the two strings can be concatenated in some order so that the
 * resulting string is good.
 *
 * A string is good if and only if all of its parentheses are balanced.
 * For example, the string '(())()' is good, while the string '())' is not.
 *
 * Return 'Yes' if there is a way to make a good string, and 'No' otherwise.
 *
 * @example
 * matchParens(['()(', ')']); // 'Yes'
 * matchParens([')', ')']); // 'No'
 *
 * @param {string[]} parts - the two strings to concatenate
 * @returns {string} 'Yes' or 'No'
 */
export function matchParens(parts) {
  const [first, second] = parts;
  return isBalanced(first + second) || isBalanced(second + first) ? "Yes" : "No";
}

function isBalanced(text) {
  let depth = 0;
  for (const char of text) {
    depth += char === "(" ? 1 : -1;
    if (depth < 0) {
      return false;
    }
  }
  return depth === 0;
}
