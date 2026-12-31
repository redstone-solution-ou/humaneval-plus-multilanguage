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
  // A subsequence need not be contiguous: a nested one exists exactly when
  // "[[]]" is a subsequence, so the second "[" is before the second-to-last "]".
  const firstOpen = brackets.indexOf("[");
  if (firstOpen < 0) {
    return false;
  }
  const secondOpen = brackets.indexOf("[", firstOpen + 1);
  if (secondOpen < 0) {
    return false;
  }
  const lastClose = brackets.lastIndexOf("]");
  if (lastClose <= 0) {
    return false;
  }
  const secondLastClose = brackets.lastIndexOf("]", lastClose - 1);
  return secondOpen < secondLastClose;
}
