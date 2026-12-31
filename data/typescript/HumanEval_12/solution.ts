/** Counts the Unicode code points of a string. */
function codePointLength(text: string): number {
  let count = 0;
  for (const _ of text) {
    count++;
  }
  return count;
}

/**
 * Returns the longest string of an array of strings.
 *
 * If several strings share the greatest length, returns the first of them.
 * Returns `null` if the array is empty.
 *
 * The length of a string is its number of characters, where a character is a
 * Unicode code point, not a byte or a UTF-16 code unit: "😀" has length 1.
 *
 * @example
 * longest([]); // null
 * longest(["a", "b", "c"]); // "a"
 * longest(["a", "bb", "ccc"]); // "ccc"
 */
export function longest(strings: readonly string[]): string | null {
  let best: string | null = null;
  let bestLength = -1;
  for (const candidate of strings) {
    const length = codePointLength(candidate);
    if (length > bestLength) {
      best = candidate;
      bestLength = length;
    }
  }
  return best;
}
