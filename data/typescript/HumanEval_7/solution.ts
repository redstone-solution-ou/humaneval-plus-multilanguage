/**
 * Filters a list of strings, keeping only the ones that contain the given substring.
 *
 * @example
 * filterBySubstring([], "a"); // []
 *
 * @example
 * filterBySubstring(["abc", "bacd", "cde", "array"], "a"); // ["abc", "bacd", "array"]
 */
export function filterBySubstring(strings: string[], substring: string): string[] {
  return strings.filter((s) => s.includes(substring));
}
