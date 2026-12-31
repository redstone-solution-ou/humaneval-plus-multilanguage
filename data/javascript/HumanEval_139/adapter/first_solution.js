/**
 * Computes the Brazilian factorial of an integer, which is defined as:
 *
 *     brazilianFactorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
 *
 * where n > 0.
 *
 * The function receives an integer and returns the special factorial of this
 * integer. The result grows very quickly, so it is returned as a BigInt.
 *
 * @example
 * specialFactorial(4); // => 288n
 *
 * @param {number} n - a positive integer
 * @returns {bigint} the special factorial of n
 */
export function specialFactorial(n) {
  let factorial = 1n;
  let result = 1n;
  for (let i = 1; i <= n; i++) {
    factorial *= BigInt(i);
    result *= factorial;
  }
  return result;
}
