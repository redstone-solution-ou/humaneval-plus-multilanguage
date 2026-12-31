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
  throw new Error("not implemented");
}
