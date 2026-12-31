/**
 * Returns the length of the given string.
 *
 * A character is a Unicode code point, not a byte or a UTF-16 code unit,
 * so a character outside the Basic Multilingual Plane counts as 1.
 *
 * @example
 * strlen(""); // 0
 *
 * @example
 * strlen("abc"); // 3
 *
 * @param {string} string
 * @returns {number} the number of code points in the string
 */
export function strlen(string) {
  let count = 0;
  for (const _ of string) {
    count += 1;
  }
  return count;
}
