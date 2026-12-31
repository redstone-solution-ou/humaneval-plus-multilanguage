/**
 * Splits a string of words, or counts some of its letters if there is nothing
 * to split on.
 *
 * - If `text` contains a space, returns the words of `text` split on whitespace.
 * - Otherwise, if `text` contains a comma, returns the words of `text` split on
 *   commas (any other whitespace, such as a newline, also separates words).
 * - Otherwise, returns the number of lower-case letters that have an odd
 *   position in the alphabet, where `a` is at position 0, `b` is at position 1,
 *   ... and `z` is at position 25.
 *
 * Consecutive separators count as one, and the list of words never contains
 * empty strings.
 *
 * @example
 * splitWords("Hello world!"); // ["Hello", "world!"]
 * splitWords("Hello,world!"); // ["Hello", "world!"]
 * splitWords("abcdef"); // 3
 */
export function splitWords(text: string): string[] | number {
  if (text.includes(" ")) {
    return splitNonEmpty(text, /\s+/);
  }
  if (text.includes(",")) {
    return splitNonEmpty(text, /[\s,]+/);
  }
  let count = 0;
  for (const char of text) {
    if (char >= "a" && char <= "z" && (char.charCodeAt(0) - 97) % 2 === 1) {
      count++;
    }
  }
  return count;
}

function splitNonEmpty(text: string, separator: RegExp): string[] {
  return text.split(separator).filter((word) => word.length > 0);
}
