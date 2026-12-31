const PRIME_HEX_DIGITS: ReadonlySet<string> = new Set("2357BD");

/**
 * Counts the hexadecimal digits of `num` that are prime numbers. A prime is a
 * natural number greater than 1 that is not a product of two smaller natural
 * numbers.
 *
 * Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
 * Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
 * So the digits to count are: 2, 3, 5, 7, B (= decimal 11), D (= decimal 13).
 *
 * You may assume that the input is always a correct hexadecimal number or an
 * empty string, and that the symbols A, B, C, D, E, F are always uppercase.
 *
 * @param num - The hexadecimal number, as a string.
 * @returns The number of digits of `num` that are prime.
 *
 * @example
 * hexKey("AB"); // 1
 * hexKey("1077E"); // 2
 * hexKey("ABED1A33"); // 4
 * hexKey("123456789ABCDEF0"); // 6
 * hexKey("2020"); // 2
 */
export function hexKey(num: string): number {
  let count = 0;
  for (const digit of num) {
    if (PRIME_HEX_DIGITS.has(digit)) {
      count++;
    }
  }
  return count;
}
