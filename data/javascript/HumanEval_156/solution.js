const NUMERALS = [
  [1000, "m"],
  [900, "cm"],
  [500, "d"],
  [400, "cd"],
  [100, "c"],
  [90, "xc"],
  [50, "l"],
  [40, "xl"],
  [10, "x"],
  [9, "ix"],
  [5, "v"],
  [4, "iv"],
  [1, "i"],
];

/**
 * Given a positive integer, returns its Roman numeral equivalent as a
 * lowercase string.
 *
 * Restrictions: 1 <= number <= 1000
 *
 * @example
 * intToMiniRoman(19); // "xix"
 * intToMiniRoman(152); // "clii"
 * intToMiniRoman(426); // "cdxxvi"
 *
 * @param {number} number - an integer from 1 to 1000
 * @returns {string} the Roman numeral, in lowercase
 */
export function intToMiniRoman(number) {
  let remaining = number;
  let result = "";
  for (const [value, numeral] of NUMERALS) {
    while (remaining >= value) {
      result += numeral;
      remaining -= value;
    }
  }
  return result;
}
