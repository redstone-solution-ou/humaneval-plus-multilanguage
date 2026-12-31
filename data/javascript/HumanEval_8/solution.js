/**
 * For a given array of integers, return a pair consisting of the sum and the
 * product of all the integers in the array.
 * The empty sum should be equal to 0n and the empty product should be equal to 1n.
 *
 * The integers are BigInt values, so that large products stay exact.
 *
 * @example
 * sumProduct([]); // [0n, 1n]
 *
 * @example
 * sumProduct([1n, 2n, 3n, 4n]); // [10n, 24n]
 *
 * @param {bigint[]} numbers
 * @returns {[bigint, bigint]} the sum and the product, in this order
 */
export function sumProduct(numbers) {
  let sum = 0n;
  let product = 1n;
  for (const n of numbers) {
    sum += n;
    product *= n;
  }
  return [sum, product];
}
