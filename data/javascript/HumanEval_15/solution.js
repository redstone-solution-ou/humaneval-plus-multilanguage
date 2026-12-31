/**
 * Return a string containing the space-delimited integers from 0 up to n, inclusive.
 *
 * @example
 * stringSequence(0); // "0"
 * stringSequence(5); // "0 1 2 3 4 5"
 *
 * @param {number} n - A non-negative integer.
 * @returns {string}
 */
export function stringSequence(n) {
  return Array.from({ length: n + 1 }, (_, i) => i).join(" ");
}
