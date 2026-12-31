/**
 * Returns `true` if the last character of the given string is an alphabetical
 * character (`a`-`z` or `A`-`Z`) and is not a part of a word, and `false`
 * otherwise.
 *
 * Note: a "word" is a group of characters separated by space.
 *
 * @example
 * checkIfLastCharIsALetter("apple pie"); // false
 * checkIfLastCharIsALetter("apple pi e"); // true
 * checkIfLastCharIsALetter("apple pi e "); // false
 * checkIfLastCharIsALetter(""); // false
 */
export function checkIfLastCharIsALetter(txt: string): boolean {
  const lastGroup = txt.slice(txt.lastIndexOf(" ") + 1);
  return /^[A-Za-z]$/.test(lastGroup);
}
