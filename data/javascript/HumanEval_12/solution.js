/**
 * Returns the longest string of an array of strings. If several strings share
 * the greatest length, returns the first one of them. Returns `null` if the
 * array is empty.
 *
 * The length of a string is its number of Unicode code points, not its number
 * of UTF-16 code units or bytes: "😀" has length 1.
 *
 * @example
 * longest([]); // null
 * longest(["a", "b", "c"]); // "a"
 * longest(["a", "bb", "ccc"]); // "ccc"
 *
 * @param {string[]} strings
 * @returns {string | null}
 */
export function longest(strings) {
  let best = null;
  let bestLength = -1;
  for (const s of strings) {
    const length = codePointLength(s);
    if (length > bestLength) {
      best = s;
      bestLength = length;
    }
  }
  return best;
}

function codePointLength(s) {
  let count = 0;
  for (const _ of s) {
    count++;
  }
  return count;
}
