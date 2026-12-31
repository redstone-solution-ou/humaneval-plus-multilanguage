/**
 * Finds how many times a given substring can be found in the original string.
 * Overlapping occurrences are counted.
 *
 * @example
 * howManyTimes("", "a"); // 0
 *
 * @example
 * howManyTimes("aaa", "a"); // 3
 *
 * @example
 * howManyTimes("aaaa", "aa"); // 3
 */
export function howManyTimes(text: string, substring: string): number {
  let count = 0;
  for (let i = 0; i + substring.length <= text.length; i++) {
    if (text.startsWith(substring, i)) {
      count++;
    }
  }
  return count;
}
