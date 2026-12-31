/**
 * Checks whether two words are made up of the same set of characters,
 * regardless of the order and the number of occurrences of each character.
 *
 * @example
 * sameChars("eabcdzzzz", "dddzzzzzzzddeddabc"); // true
 * sameChars("abcd", "dddddddabc"); // true
 * sameChars("dddddddabc", "abcd"); // true
 * sameChars("eabcd", "dddddddabc"); // false
 * sameChars("abcd", "dddddddabce"); // false
 * sameChars("eabcdzzzz", "dddzzzzzzzddddabc"); // false
 */
export function sameChars(s0: string, s1: string): boolean {
  const chars0 = new Set<string>(s0);
  const chars1 = new Set<string>(s1);
  if (chars0.size !== chars1.size) {
    return false;
  }
  for (const ch of chars0) {
    if (!chars1.has(ch)) {
      return false;
    }
  }
  return true;
}
