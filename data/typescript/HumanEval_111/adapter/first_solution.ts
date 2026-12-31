/**
 * Given a string of space-separated lowercase letters, returns a map from each
 * letter with the most repetitions to its number of occurrences.
 * If several letters share the highest count, all of them are returned.
 *
 * The letters are not limited to ASCII: a letter is one Unicode code point,
 * not a byte or a UTF-16 code unit. Only the space character " " separates
 * letters, and spaces are never counted. The order of the entries in the map
 * does not matter.
 *
 * @example
 * histogram("a b c"); // new Map([["a", 1], ["b", 1], ["c", 1]])
 * histogram("a b b a"); // new Map([["a", 2], ["b", 2]])
 * histogram("a b c a b"); // new Map([["a", 2], ["b", 2]])
 * histogram("b b b b a"); // new Map([["b", 4]])
 * histogram(""); // new Map()
 *
 * @param test - The space-separated letters.
 * @returns The most frequent letters, each with its count.
 */
export function histogram(test: string): Map<string, number> {
  const counts = new Map<string, number>();
  let max = 0;
  for (const letter of test.split(" ")) {
    if (letter === "") {
      continue;
    }
    const count = (counts.get(letter) ?? 0) + 1;
    counts.set(letter, count);
    max = Math.max(max, count);
  }

  const result = new Map<string, number>();
  for (const [letter, count] of counts) {
    if (count === max) {
      result.set(letter, count);
    }
  }
  return result;
}
