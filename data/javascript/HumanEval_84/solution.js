/**
 * Given a non-negative integer n, return the sum of its decimal digits,
 * written in binary.
 *
 * @example
 * solve(1000); // the sum of the digits is 1, returns "1"
 * solve(150);  // the sum of the digits is 6, returns "110"
 * solve(147);  // the sum of the digits is 12, returns "1100"
 *
 * @param {number} n - an integer, 0 <= n <= 10000
 * @returns {string} the sum of the decimal digits of n, as a binary string
 */
export function solve(n) {
  let sum = 0;
  for (const digit of String(n)) {
    sum += Number(digit);
  }
  return sum.toString(2);
}
