/**
 * Counts the uppercase vowels (A, E, I, O, U) at even indices of a string.
 *
 * Indices are zero-based.
 *
 * @example
 * countUpper("aBCdEf"); // => 1
 * countUpper("abcdefg"); // => 0
 * countUpper("dBBE"); // => 0
 *
 * @param {string} s - The string to examine.
 * @returns {number} The number of uppercase vowels at even indices.
 */
export function countUpper(s) {
  let count = 0;
  for (let i = 0; i < s.length; i += 2) {
    if ("AEIOU".includes(s[i])) {
      count++;
    }
  }
  return count;
}
