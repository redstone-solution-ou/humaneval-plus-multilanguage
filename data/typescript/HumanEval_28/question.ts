/**
 * Concatenates a list of strings into a single string.
 *
 * The strings can contain non-ASCII text. A character is a Unicode code point,
 * not a byte or a UTF-16 code unit, and each character is kept unchanged and
 * in order.
 *
 * @param strings - The strings to concatenate.
 * @returns The concatenation of all the strings, or `""` for an empty list.
 *
 * @example
 * concatenate([]); // ""
 *
 * @example
 * concatenate(["a", "b", "c"]); // "abc"
 */
export function concatenate(strings: readonly string[]): string {
  throw new Error("not implemented");
}
