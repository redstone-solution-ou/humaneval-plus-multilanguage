const PRIME_HEX_DIGITS = new Set(["2", "3", "5", "7", "B", "D"]);

/**
 * Counts the hexadecimal digits of a number that are primes.
 *
 * The function receives a hexadecimal number as a string and counts the
 * hexadecimal digits that are primes (a prime number, or a prime, is a natural
 * number greater than 1 that is not a product of two smaller natural numbers).
 *
 * Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
 * Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
 * So the digits to count are: 2, 3, 5, 7, B (= decimal 11), D (= decimal 13).
 *
 * Note: you may assume that the input is always a correct hexadecimal number
 * or an empty string, and that the symbols A, B, C, D, E, F are always
 * uppercase.
 *
 * @example
 * hexKey("AB"); // 1
 * hexKey("1077E"); // 2
 * hexKey("ABED1A33"); // 4
 * hexKey("123456789ABCDEF0"); // 6
 * hexKey("2020"); // 2
 *
 * @param {string} num - The hexadecimal number, or an empty string.
 * @returns {number} The number of prime hexadecimal digits in `num`.
 */
export function hexKey(num) {
  let count = 0;
  for (const digit of num) {
    if (PRIME_HEX_DIGITS.has(digit)) {
      count += 1;
    }
  }
  return count;
}
