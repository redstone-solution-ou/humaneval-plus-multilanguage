/**
 * Returns a tuple with the sum and the product of all the integers in an array.
 *
 * The sum of an empty array is `0n`, and its product is `1n`.
 *
 * @param numbers - The integers to add and to multiply.
 * @returns The tuple `[sum, product]`.
 *
 * @example
 * sumProduct([]); // [0n, 1n]
 *
 * @example
 * sumProduct([1n, 2n, 3n, 4n]); // [10n, 24n]
 */
export function sumProduct(numbers: bigint[]): [bigint, bigint] {
  let sum = 0n;
  let product = 1n;
  for (const n of numbers) {
    sum += n;
    product *= n;
  }
  return [sum, product];
}
