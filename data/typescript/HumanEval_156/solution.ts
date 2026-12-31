const NUMERALS: ReadonlyArray<readonly [number, string]> = [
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
 * Converts a positive integer to its Roman numeral equivalent,
 * returned as a lowercase string.
 *
 * Restrictions: `1 <= num <= 1000`
 *
 * @param num - The integer to convert.
 * @returns The lowercase Roman numeral for `num`.
 *
 * @example
 * intToMiniRoman(19); // "xix"
 * intToMiniRoman(152); // "clii"
 * intToMiniRoman(426); // "cdxxvi"
 */
export function intToMiniRoman(num: number): string {
  let remaining = num;
  let result = "";
  for (const [value, numeral] of NUMERALS) {
    while (remaining >= value) {
      result += numeral;
      remaining -= value;
    }
  }
  return result;
}
