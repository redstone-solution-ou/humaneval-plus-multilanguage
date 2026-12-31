/**
 * Given a string, find out how many distinct characters (regardless of case)
 * it consists of.
 *
 * A character is a Unicode code point, not a byte or a UTF-16 code unit.
 * Case is ignored by converting the whole string to lowercase with the default
 * Unicode mapping (as `String.prototype.toLowerCase` does) and counting the
 * distinct code points of the lowercase string.
 *
 * @param {string} string
 * @returns {number} the number of distinct characters
 *
 * @example
 * countDistinctCharacters("xyzXYZ"); // 3
 *
 * @example
 * countDistinctCharacters("Jerry"); // 4
 */
export function countDistinctCharacters(string) {
  // A string iterates by code point, so the set holds whole characters.
  return new Set(string.toLowerCase()).size;
}
