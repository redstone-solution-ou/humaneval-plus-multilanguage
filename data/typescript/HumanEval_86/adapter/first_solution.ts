function sortCharacters(word: string): string {
  return Array.from(word)
    .sort((a, b) => a.codePointAt(0)! - b.codePointAt(0)!)
    .join("");
}

/**
 * Returns an ordered version of the given string.
 *
 * In the ordered version, every word (words are separated by spaces) is
 * replaced by a new word whose characters are arranged in ascending order of
 * their character codes.
 *
 * Note: the order of the words and the blank spaces of the sentence must be
 * preserved.
 *
 * @param s - The string to transform.
 * @returns The string with the characters of each word sorted.
 *
 * @example
 * antiShuffle("Hi"); // "Hi"
 * antiShuffle("hello"); // "ehllo"
 * antiShuffle("Hello World!!!"); // "Hello !!!Wdlor"
 */
export function antiShuffle(s: string): string {
  return s.split(" ").map(sortCharacters).join(" ");
}
