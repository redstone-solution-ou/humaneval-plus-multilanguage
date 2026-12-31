/**
 * Filters an array of strings, keeping only the ones that start with the given
 * prefix. The order of the strings is preserved.
 *
 * Strings may contain non-ASCII text. A character is a Unicode code point, not
 * a byte or a UTF-16 code unit.
 *
 * @example
 * filterByPrefix([], "a"); // []
 *
 * @example
 * filterByPrefix(["abc", "bcd", "cde", "array"], "a"); // ["abc", "array"]
 *
 * @param {string[]} strings - The strings to filter.
 * @param {string} prefix - The prefix to look for.
 * @returns {string[]} The strings that start with `prefix`.
 */
export function filterByPrefix(strings, prefix) {
  return strings.filter((s) => s.startsWith(prefix));
}
