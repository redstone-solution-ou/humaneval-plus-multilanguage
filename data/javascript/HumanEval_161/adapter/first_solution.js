/**
 * Swaps the case of each letter of a string: a lowercase letter becomes
 * uppercase, and an uppercase letter becomes lowercase. All other characters
 * stay as they are. If the string contains no letters, returns the string
 * reversed instead.
 *
 * A character is a Unicode code point, not a byte or a UTF-16 code unit.
 * A letter is a character of the Unicode general category L (`\p{L}`).
 * A letter that is neither lowercase nor uppercase (for example "中" or the
 * titlecase "ǅ") stays as it is, but it still counts as a letter.
 * Each letter is converted on its own, with the full Unicode case mapping,
 * so one letter can become several characters ("ß" becomes "SS").
 *
 * @example
 * solve("1234"); // "4321"
 * solve("ab"); // "AB"
 * solve("#a@C"); // "#A@c"
 *
 * @param {string} s
 * @returns {string}
 */
export function solve(s) {
  const chars = Array.from(s);
  if (!/\p{L}/u.test(s)) {
    return chars.reverse().join("");
  }
  return chars.map(swapLetterCase).join("");
}

function swapLetterCase(ch) {
  if (!/\p{L}/u.test(ch)) return ch;
  if (/\p{Uppercase}/u.test(ch)) return ch.toLowerCase();
  if (/\p{Lowercase}/u.test(ch)) return ch.toUpperCase();
  return ch;
}
