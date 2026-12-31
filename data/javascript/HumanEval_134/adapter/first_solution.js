/**
 * Returns true if the last character of the given string is an alphabetical
 * character and is not a part of a word, and false otherwise.
 *
 * Note: a "word" is a group of characters separated by spaces.
 *
 * @example
 * checkIfLastCharIsALetter("apple pie"); // => false
 * checkIfLastCharIsALetter("apple pi e"); // => true
 * checkIfLastCharIsALetter("apple pi e "); // => false
 * checkIfLastCharIsALetter(""); // => false
 *
 * @param {string} txt - The string to examine.
 * @returns {boolean} Whether the last character is a standalone letter.
 */
export function checkIfLastCharIsALetter(txt) {
  const lastGroup = txt.split(" ").at(-1);
  return /^\p{L}$/u.test(lastGroup);
}
