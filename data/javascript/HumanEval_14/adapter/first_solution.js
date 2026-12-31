/**
 * Returns all non-empty prefixes of the input string, from shortest to longest.
 *
 * A character is a Unicode code point, not a byte or a UTF-16 code unit, so a
 * prefix never splits a surrogate pair.
 *
 * @param {string} string
 * @returns {string[]}
 *
 * @example
 * allPrefixes("abc"); // ["a", "ab", "abc"]
 */
export function allPrefixes(string) {
  const prefixes = [];
  let prefix = "";
  for (const char of string) {
    prefix += char;
    prefixes.push(prefix);
  }
  return prefixes;
}
