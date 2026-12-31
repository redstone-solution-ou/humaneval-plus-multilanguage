/**
 * Returns an ordered version of a string.
 *
 * In the ordered version, every word (words are separated by spaces) is
 * replaced by a new word whose characters are arranged in ascending order
 * of their ASCII value.
 *
 * Note: keep the order of the words and the blank spaces of the sentence.
 *
 * @param {string} s - The input string.
 * @returns {string} The ordered version of `s`.
 *
 * @example
 * antiShuffle("Hi"); // returns "Hi"
 * antiShuffle("hello"); // returns "ehllo"
 * antiShuffle("Hello World!!!"); // returns "Hello !!!Wdlor"
 */
export function antiShuffle(s) {
  return s
    .split(" ")
    .map((word) =>
      [...word].sort((a, b) => a.codePointAt(0) - b.codePointAt(0)).join(""),
    )
    .join(" ");
}
