/**
 * Returns the word with the maximum number of unique characters.
 *
 * The array contains different words. If several words have the maximum number
 * of unique characters, returns the one that comes first in lexicographical
 * order.
 *
 * @example
 * findMax(["name", "of", "string"]); // "string"
 * findMax(["name", "enam", "game"]); // "enam"
 * findMax(["aaaaaaa", "bb", "cc"]); // "aaaaaaa"
 */
export function findMax(words: readonly string[]): string {
  let best = "";
  let bestCount = 0;
  for (const word of words) {
    const count = new Set(word).size;
    if (count > bestCount || (count === bestCount && word < best)) {
      best = word;
      bestCount = count;
    }
  }
  return best;
}
