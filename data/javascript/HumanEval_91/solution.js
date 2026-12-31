/**
 * Counts the boredoms in a string of words.
 *
 * A boredom is a sentence that starts with the word "I", that is, with "I"
 * followed by a space. Sentences are delimited by ".", "?" or "!", and the
 * whitespace at the start and at the end of a sentence is not part of it.
 *
 * @param {string} s - The text to examine.
 * @returns {number} The number of boredoms in the text.
 *
 * @example
 * isBored("Hello world"); // 0
 *
 * @example
 * isBored("The sky is blue. The sun is shining. I love this weather"); // 1
 */
export function isBored(s) {
  const space = "[\\t\\n\\v\\f\\r \\x1c-\\x1f\\x85\\xa0\\u1680\\u2000-\\u200a\\u2028\\u2029\\u202f\\u205f\\u3000]";
  const edges = new RegExp(`^${space}+|${space}+$`, "g");
  return s
    .split(/[.?!]/)
    .map((sentence) => sentence.replace(edges, ""))
    .filter((sentence) => sentence.startsWith("I ")).length;
}
