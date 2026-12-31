/**
 * Given a string, finds out how many distinct characters (regardless of case)
 * it consists of.
 *
 * A character is a Unicode code point, not a byte or a UTF-16 code unit.
 * Case is ignored by converting the whole string to lowercase (the full,
 * locale-independent Unicode mapping): the result is the number of distinct
 * code points in the lowercase string.
 *
 * @param text - The string to examine; it may contain non-ASCII text.
 * @returns The number of distinct characters, ignoring case.
 *
 * @example
 * countDistinctCharacters("xyzXYZ"); // 3
 *
 * @example
 * countDistinctCharacters("Jerry"); // 4
 */
export function countDistinctCharacters(text: string): number {
  // Iterating over a string yields code points, not UTF-16 code units.
  return new Set<string>(text.toLowerCase()).size;
}
