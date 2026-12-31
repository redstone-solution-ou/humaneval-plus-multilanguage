/**
 * Splits a string into words, or counts some of its letters if there is
 * nothing to split on.
 *
 * - If the text contains a space, returns the array of its words, split on
 *   whitespace.
 * - Otherwise, if the text contains a comma, returns the array of its words,
 *   split on commas (and on any other whitespace, such as tabs or newlines).
 * - Otherwise, returns the number of lowercase letters (a-z) that have an odd
 *   position in the alphabet, where "a" is at position 0, "b" is at
 *   position 1, ... and "z" is at position 25.
 *
 * Consecutive, leading and trailing separators never produce empty words.
 *
 * @example
 * splitWords("Hello world!"); // ["Hello", "world!"]
 * splitWords("Hello,world!"); // ["Hello", "world!"]
 * splitWords("abcdef"); // 3
 *
 * @param {string} text - The text to split.
 * @returns {string[] | number} The words, or the number of matching letters.
 */
export function splitWords(text) {
  if (text.includes(" ")) {
    return text.split(/\s+/).filter((word) => word !== "");
  }
  if (text.includes(",")) {
    return text.split(/[\s,]+/).filter((word) => word !== "");
  }
  let count = 0;
  for (const char of text) {
    if (char >= "a" && char <= "z" && (char.charCodeAt(0) - 97) % 2 === 1) {
      count++;
    }
  }
  return count;
}
