/**
 * Returns the length of the given string.
 *
 * The length is the number of characters, where a character is a Unicode code
 * point, not a byte or a UTF-16 code unit. The string can contain non-ASCII text.
 *
 * @example
 * strlen(""); // 0
 *
 * @example
 * strlen("abc"); // 3
 */
export function strlen(string: string): number {
  let count = 0;
  for (const _ of string) {
    count++;
  }
  return count;
}
