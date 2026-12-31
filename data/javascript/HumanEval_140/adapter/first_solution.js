/**
 * Replaces every space in `text` with an underscore, except that each run of
 * more than 2 consecutive spaces is replaced as a whole with a single "-".
 *
 * Only the space character " " (U+0020) counts as a space. The text can hold
 * non-ASCII characters: a character is a Unicode code point, not a byte or a
 * UTF-16 code unit. All characters other than spaces are kept unchanged.
 *
 * @example
 * fixSpaces("Example"); // "Example"
 * fixSpaces("Example 1"); // "Example_1"
 * fixSpaces(" Example 2"); // "_Example_2"
 * fixSpaces(" Example   3"); // "_Example-3"
 *
 * @param {string} text
 * @returns {string}
 */
export function fixSpaces(text) {
  return text.replace(/ {3,}/g, "-").replaceAll(" ", "_");
}
