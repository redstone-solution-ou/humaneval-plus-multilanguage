/**
 * Given a string of words, returns an array of the words split on
 * whitespace. If no whitespace exists in the text, splits on commas ",". If
 * no commas exist, returns the number of lowercase letters with an odd order
 * in the alphabet, where "a" has order 0, "b" has order 1, ... and "z" has
 * order 25.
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
  const whitespace =
    /[\t\n\v\f\r \x1c-\x1f\x85\xa0\u1680\u2000-\u200a\u2028\u2029\u202f\u205f\u3000]+/;
  if (/[ \n\r\t]/.test(text)) {
    return text.split(whitespace).filter((word) => word !== "");
  }
  if (text.includes(",")) {
    return text
      .replaceAll(",", " ")
      .split(whitespace)
      .filter((word) => word !== "");
  }
  let count = 0;
  for (const char of text) {
    if (/^\p{Lowercase}$/u.test(char) && (char.codePointAt(0) - 97) % 2 === 1) {
      count++;
    }
  }
  return count;
}
