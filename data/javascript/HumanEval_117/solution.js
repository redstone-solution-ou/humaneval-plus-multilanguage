/**
 * Returns the words of `s` that contain exactly `n` consonants, in the order
 * in which they appear in `s`.
 *
 * If `s` is empty, the result is an empty array.
 * You may assume that `s` contains only letters and spaces.
 *
 * @example
 * selectWords("Mary had a little lamb", 4); // ["little"]
 * selectWords("Mary had a little lamb", 3); // ["Mary", "lamb"]
 * selectWords("simple white space", 2); // []
 * selectWords("Hello world", 4); // ["world"]
 * selectWords("Uncle sam", 3); // ["Uncle"]
 *
 * @param {string} s - A string of letters and spaces.
 * @param {number} n - The exact number of consonants, a non-negative integer.
 * @returns {string[]} The words with exactly `n` consonants.
 */
export function selectWords(s, n) {
  return s
    .split(/\s+/)
    .filter((word) => word !== "" && countConsonants(word) === n);
}

function countConsonants(word) {
  let count = 0;
  for (const letter of word.toLowerCase()) {
    if (!"aeiou".includes(letter)) {
      count += 1;
    }
  }
  return count;
}
