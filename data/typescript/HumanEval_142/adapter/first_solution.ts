/**
 * Transforms each entry of a list of integers according to its (zero-based)
 * index, and returns the sum of all the resulting entries:
 *
 * - if the index is a multiple of 3, the entry is squared;
 * - if the index is a multiple of 4 and not a multiple of 3, the entry is cubed;
 * - otherwise, the entry is left unchanged.
 *
 * The input array is not modified. The sum of an empty array is `0n`.
 *
 * @example
 * sumSquares([1n, 2n, 3n]); // 6n
 * sumSquares([]); // 0n
 * sumSquares([-1n, -5n, 2n, -1n, -5n]); // -126n
 */
export function sumSquares(numbers: readonly bigint[]): bigint {
  let sum = 0n;
  numbers.forEach((value, index) => {
    if (index % 3 === 0) {
      sum += value * value;
    } else if (index % 4 === 0) {
      sum += value * value * value;
    } else {
      sum += value;
    }
  });
  return sum;
}
