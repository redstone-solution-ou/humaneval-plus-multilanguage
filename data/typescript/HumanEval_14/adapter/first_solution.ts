/**
 * Returns all the non-empty prefixes of `text`, from the shortest to the longest.
 *
 * A character is a Unicode code point, not a byte or a UTF-16 code unit: each
 * prefix has one code point more than the previous one, and a surrogate pair is
 * never split.
 *
 * @example
 * allPrefixes("abc"); // ["a", "ab", "abc"]
 */
export function allPrefixes(text: string): string[] {
  const prefixes: string[] = [];
  let prefix = "";
  for (const character of text) {
    prefix += character;
    prefixes.push(prefix);
  }
  return prefixes;
}
