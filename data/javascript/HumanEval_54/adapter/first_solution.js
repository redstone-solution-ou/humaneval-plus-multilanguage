/**
 * Check if two words have the same characters.
 *
 * Only the set of distinct characters matters, not their order or how many
 * times each one occurs.
 *
 * @example
 * sameChars("eabcdzzzz", "dddzzzzzzzddeddabc"); // => true
 * sameChars("abcd", "dddddddabc"); // => true
 * sameChars("dddddddabc", "abcd"); // => true
 * sameChars("eabcd", "dddddddabc"); // => false
 * sameChars("abcd", "dddddddabce"); // => false
 * sameChars("eabcdzzzz", "dddzzzzzzzddddabc"); // => false
 *
 * @param {string} s0
 * @param {string} s1
 * @returns {boolean}
 */
export function sameChars(s0, s1) {
  const chars0 = new Set(s0);
  const chars1 = new Set(s1);
  if (chars0.size !== chars1.size) {
    return false;
  }
  for (const char of chars0) {
    if (!chars1.has(char)) {
      return false;
    }
  }
  return true;
}
