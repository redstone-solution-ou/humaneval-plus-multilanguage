/**
 * Filters a list of strings, keeping only the ones that contain the given substring.
 *
 * @example
 * filterBySubstring([], "a"); // []
 *
 * @example
 * filterBySubstring(["abc", "bacd", "cde", "array"], "a"); // ["abc", "bacd", "array"]
 *
 * @param {string[]} strings - The strings to filter.
 * @param {string} substring - The substring to look for.
 * @returns {string[]} The strings that contain `substring`, in their original order.
 */
export function filterBySubstring(strings, substring) {
  return strings.filter((s) => s.includes(substring));
}
