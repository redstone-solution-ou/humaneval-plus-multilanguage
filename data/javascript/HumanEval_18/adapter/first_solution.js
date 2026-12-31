/**
 * Find how many times a given substring can be found in the original string.
 * Overlapping occurrences are counted.
 *
 * @param {string} string - The string to search in.
 * @param {string} substring - The substring to look for.
 * @returns {number} The number of occurrences, including overlapping ones.
 *
 * @example
 * howManyTimes("", "a"); // 0
 * howManyTimes("aaa", "a"); // 3
 * howManyTimes("aaaa", "aa"); // 3
 */
export function howManyTimes(string, substring) {
  let count = 0;
  for (let i = 0; i + substring.length <= string.length; i++) {
    if (string.startsWith(substring, i)) {
      count++;
    }
  }
  return count;
}
