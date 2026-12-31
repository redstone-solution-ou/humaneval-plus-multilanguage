/**
 * Splits a string that contains multiple groups of nested parentheses into
 * separate strings, one for each group, and returns them in order.
 *
 * Separate groups are balanced (each opening parenthesis is properly closed)
 * and are not nested within each other. Any spaces in the input are ignored.
 *
 * @param parenString - The string of parenthesis groups, possibly with spaces.
 * @returns The balanced top-level groups, without spaces.
 *
 * @example
 * separateParenGroups("( ) (( )) (( )( ))"); // ["()", "(())", "(()())"]
 */
export function separateParenGroups(parenString: string): string[] {
  const groups: string[] = [];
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
