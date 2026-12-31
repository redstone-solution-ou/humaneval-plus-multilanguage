/**
 * Given a non-negative integer `n`, returns the sum of its decimal digits,
 * written as a binary string.
 *
 * @example
 * solve(1000); // the sum of the digits is 1, the result is "1"
 * solve(150);  // the sum of the digits is 6, the result is "110"
 * solve(147);  // the sum of the digits is 12, the result is "1100"
 *
 * @param n - an integer, with 0 <= n <= 10000
 * @returns the binary representation of the digit sum, without a prefix
 */
export function solve(n: number): string {
  let sum = 0;
  for (let rest = n; rest > 0; rest = Math.floor(rest / 10)) {
    sum += rest % 10;
  }
  return sum.toString(2);
}
