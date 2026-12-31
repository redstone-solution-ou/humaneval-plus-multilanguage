/**
 * Splits a string containing multiple groups of nested parentheses into
 * separate strings, one per group, and returns them as an array.
 *
 * Separate groups are balanced (each opening parenthesis is properly closed)
 * and are not nested within each other. Any spaces in the input string are
 * ignored.
 *
 * @example
 * separateParenGroups("( ) (( )) (( )( ))");
 * // => ["()", "(())", "(()())"]
 *
 * @param {string} parenString - The string of parenthesis groups.
 * @returns {string[]} The separate groups, in order, without spaces.
 */
export function separateParenGroups(parenString) {
  const groups = [];
  let current = "";
  let depth = 0;

  for (const char of parenString) {
    if (char === "(") {
      depth += 1;
      current += char;
    } else if (char === ")") {
      depth -= 1;
      current += char;
      if (depth === 0) {
        groups.push(current);
        current = "";
      }
    }
  }

  return groups;
}
