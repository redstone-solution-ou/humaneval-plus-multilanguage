/**
 * Splits a string of words, or counts some of its letters if there is nothing
 * to split on.
 *
 * - If `text` contains whitespace, returns the list of the words of `text`
 *   split on whitespace.
 * - Otherwise, if `text` contains a comma, returns the list of the words of
 *   `text` split on commas `','`.
 * - Otherwise, returns the number of lower-case letters that have an odd
 *   position in the alphabet, where `a` is at position 0, `b` is at position 1,
 *   ... and `z` is at position 25.
 *
 * @example
 * splitWords("Hello world!"); // ["Hello", "world!"]
 * splitWords("Hello,world!"); // ["Hello", "world!"]
 * splitWords("abcdef"); // 3
 */
export function splitWords(text: string): string[] | number {
  if (/[ \t\n\r]/.test(text)) {
    // The whitespace characters of Unicode, with the separators U+001C to U+001F.
    return text
      .split(/[\t\n\v\f\r\x1c-\x1f \x85\xa0\u1680\u2000-\u200a\u2028\u2029\u202f\u205f\u3000]+/)
      .filter((word) => word.length > 0);
  }
  if (text.includes(",")) {
    // A word is never empty: commas in a row, or at an end, give no word.
    return text.split(",").filter((word) => word.length > 0);
  }
  let count = 0;
  for (const char of text) {
    if (char >= "a" && char <= "z" && (char.charCodeAt(0) - 97) % 2 === 1) {
      count++;
    }
  }
  return count;
}
