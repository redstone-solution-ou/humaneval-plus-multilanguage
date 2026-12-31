const VOWELS: ReadonlySet<string> = new Set("aeiouAEIOU");

function countConsonants(word: string): number {
  let count = 0;
  for (const letter of word) {
    if (!VOWELS.has(letter)) {
      count++;
    }
  }
  return count;
}

/**
 * Returns all words of the string `s` that contain exactly `n` consonants,
 * in the order in which they appear in `s`.
 *
 * If the string `s` is empty, the function returns an empty array.
 *
 * Note: you may assume that the input string contains only letters and spaces.
 *
 * @param s - The string to take the words from.
 * @param n - The exact number of consonants, a non-negative integer.
 * @returns The matching words, in order of appearance.
 *
 * @example
 * selectWords("Mary had a little lamb", 4); // ["little"]
 * selectWords("Mary had a little lamb", 3); // ["Mary", "lamb"]
 * selectWords("simple white space", 2); // []
 * selectWords("Hello world", 4); // ["world"]
 * selectWords("Uncle sam", 3); // ["Uncle"]
 */
export function selectWords(s: string, n: number): string[] {
  return s
    .split(/\s+/)
    .filter((word) => word.length > 0 && countConsonants(word) === n);
}
