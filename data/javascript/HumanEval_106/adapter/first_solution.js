/**
 * Returns an array of `n` BigInts, where the element for `i` (with `i`
 * starting from 1) is the factorial of `i` if `i` is even, or the sum of the
 * numbers from 1 to `i` otherwise.
 *
 * The factorial of `i` is the product of the numbers from 1 to `i`
 * (1 * 2 * ... * i).
 *
 * @example
 * f(5); // [1n, 2n, 6n, 24n, 15n]
 *
 * @param {number} n - The size of the array, a non-negative integer.
 * @returns {bigint[]} The array of the `n` values.
 */
export function f(n) {
  const result = [];
  let factorial = 1n;
  let sum = 0n;
  for (let i = 1; i <= n; i++) {
    const value = BigInt(i);
    factorial *= value;
    sum += value;
    result.push(i % 2 === 0 ? factorial : sum);
  }
  return result;
}
