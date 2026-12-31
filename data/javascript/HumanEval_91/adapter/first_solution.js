/**
 * Counts the boredoms in a string of words.
 *
 * A boredom is a sentence that starts with the word "I", that is, with "I"
 * followed by a space. Sentences are delimited by ".", "?" or "!", and the
 * whitespace after a delimiter is not part of the next sentence.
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
  return s
    .split(/[.?!]\s*/)
    .filter((sentence) => sentence.startsWith("I ")).length;
}
