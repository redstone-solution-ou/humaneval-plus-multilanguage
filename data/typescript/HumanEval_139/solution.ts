/**
 * Computes the Brazilian factorial of `n`, which is defined as:
 *
 *     brazilianFactorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
 *
 * where `n > 0`.
 *
 * The result grows very quickly, so it is returned as a `bigint`.
 *
 * @param n - A positive integer.
 * @returns The special factorial of `n`.
 *
 * @example
 * specialFactorial(4); // 288n
 */
export function specialFactorial(n: number): bigint {
  let factorial = 1n;
  let result = 1n;
  for (let i = 1; i <= n; i++) {
    factorial *= BigInt(i);
    result *= factorial;
  }
  return result;
}
