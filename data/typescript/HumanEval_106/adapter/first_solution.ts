/**
 * Returns an array of size `n` such that the value of the element at index `i`
 * is the factorial of `i` if `i` is even, or the sum of the numbers from 1 to
 * `i` otherwise.
 *
 * `i` starts from 1.
 *
 * The factorial of `i` is the multiplication of the numbers from 1 to `i`
 * (1 * 2 * ... * i). The values can be larger than `Number.MAX_SAFE_INTEGER`,
 * so the elements of the result are bigints.
 *
 * @example
 * f(5); // [1n, 2n, 6n, 24n, 15n]
 *
 * @param n - The size of the array, a non-negative integer.
 * @returns The array of the `n` values.
 */
export function f(n: number): bigint[] {
  const result: bigint[] = [];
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
