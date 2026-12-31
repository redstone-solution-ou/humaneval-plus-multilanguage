/**
 * Swaps the case of every letter of `s`, from lower to upper or vice versa,
 * and keeps every other character as it is. If `s` contains no letters,
 * returns `s` reversed instead.
 *
 * A character is a Unicode code point, not a byte or a UTF-16 code unit: a
 * character above U+FFFF is never split, also when the string is reversed.
 * A letter is a character of the Unicode general category L. A letter that is
 * neither uppercase nor lowercase (for example "中") stays as it is, but it
 * still counts as a letter. Each letter is converted on its own, with the full
 * locale-independent Unicode case mapping, so one letter can become several
 * characters (for example "ß" becomes "SS").
 *
 * @param s - The string to transform.
 * @returns The resulting string.
 *
 * @example
 * solve("1234"); // "4321"
 * solve("ab"); // "AB"
 * solve("#a@C"); // "#A@c"
 */
export function solve(s: string): string {
  const chars = Array.from(s);
  if (!chars.some(isLetter)) {
    return chars.reverse().join("");
  }
  return chars.map((ch) => (isLetter(ch) ? swapCase(ch) : ch)).join("");
}

function isLetter(ch: string): boolean {
  return /^\p{L}$/u.test(ch);
}

function swapCase(ch: string): string {
  if (/^\p{Uppercase}$/u.test(ch)) {
    return ch.toLowerCase();
  }
  if (/^\p{Lowercase}$/u.test(ch)) {
    return ch.toUpperCase();
  }
  return ch;
}
