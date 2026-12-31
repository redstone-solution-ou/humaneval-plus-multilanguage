/**
 * Filters an array of strings, keeping only the ones that start with the given prefix.
 *
 * The kept strings stay in their original order, and duplicates are preserved.
 * The input array is not modified.
 *
 * The strings may contain non-ASCII text. A character is a Unicode code point,
 * not a byte or a UTF-16 code unit. Characters are compared exactly, with no
 * Unicode normalization and no case folding.
 *
 * @example
 * filterByPrefix([], "a"); // []
 *
 * @example
 * filterByPrefix(["abc", "bcd", "cde", "array"], "a"); // ["abc", "array"]
 *
 * @param strings - The strings to filter.
 * @param prefix - The prefix to look for.
 * @returns A new array of the strings that start with `prefix`.
 */
export function filterByPrefix(strings: readonly string[], prefix: string): string[] {
  return strings.filter((s) => s.startsWith(prefix));
}
