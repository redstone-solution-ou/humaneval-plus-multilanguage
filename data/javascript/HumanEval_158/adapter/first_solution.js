/**
 * Returns the word with the maximum number of unique characters.
 * If several words have the maximum number of unique characters, returns the
 * one that comes first in lexicographical order.
 *
 * @param {string[]} words - A non-empty array of different words.
 * @returns {string} The word with the most unique characters.
 *
 * @example
 * findMax(["name", "of", "string"]); // "string"
 * findMax(["name", "enam", "game"]); // "enam"
 * findMax(["aaaaaaa", "bb", "cc"]); // "aaaaaaa"
 */
export function findMax(words) {
  let best = words[0];
  let bestCount = new Set(best).size;
  for (const word of words) {
    const count = new Set(word).size;
    if (count > bestCount || (count === bestCount && word < best)) {
      best = word;
      bestCount = count;
    }
  }
  return best;
}
