/**
 * Given a string of lowercase letters separated by single spaces, returns a Map
 * from each letter with the most repetitions to its count.
 * If several letters have the same highest count, returns all of them.
 * The order of the entries in the Map does not matter.
 *
 * The text may contain non-ASCII characters. A character is a Unicode code
 * point, not a byte or a UTF-16 code unit.
 *
 * @example
 * histogram("a b c");     // new Map([["a", 1], ["b", 1], ["c", 1]])
 * histogram("a b b a");   // new Map([["a", 2], ["b", 2]])
 * histogram("a b c a b"); // new Map([["a", 2], ["b", 2]])
 * histogram("b b b b a"); // new Map([["b", 4]])
 * histogram("");          // new Map()
 *
 * @param {string} text - the space-separated letters
 * @returns {Map<string, number>} the most frequent letters and their count
 */
export function histogram(text) {
  const counts = new Map();
  let max = 0;
  for (const letter of text.split(" ")) {
    if (letter === "") continue;
    const count = (counts.get(letter) ?? 0) + 1;
    counts.set(letter, count);
    max = Math.max(max, count);
  }
  return new Map([...counts].filter(([, count]) => count === max));
}
