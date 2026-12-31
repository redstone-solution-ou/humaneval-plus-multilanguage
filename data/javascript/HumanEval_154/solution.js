/**
 * Checks whether the second word, or any of its rotations, is a substring of
 * the first word.
 *
 * @param {string} a - The word to search in.
 * @param {string} b - The word whose rotations are searched for.
 * @returns {boolean} `true` if `b` or any rotation of `b` is a substring of `a`,
 *   `false` otherwise.
 *
 * @example
 * cycpatternCheck("abcd", "abd"); // => false
 * cycpatternCheck("hello", "ell"); // => true
 * cycpatternCheck("whassup", "psus"); // => false
 * cycpatternCheck("abab", "baa"); // => true
 * cycpatternCheck("efef", "eeff"); // => false
 * cycpatternCheck("himenss", "simen"); // => true
 */
export function cycpatternCheck(a, b) {
  // The empty word is a substring of every word.
  if (b.length === 0) {
    return true;
  }
  if (b.length > a.length) {
    return false;
  }
  for (let i = 0; i < b.length; i++) {
    if (a.includes(b.slice(i) + b.slice(0, i))) {
      return true;
    }
  }
  return false;
}
