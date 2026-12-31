/**
 * Transforms the entries of a list of integers according to their
 * (zero-based) index, and returns the sum of all the resulting entries:
 *
 * - if the index is a multiple of 3, the entry is squared;
 * - if the index is a multiple of 4 and not a multiple of 3, the entry is cubed;
 * - otherwise, the entry is left unchanged.
 *
 * The integers are BigInts, because the sum can exceed the safe range of a
 * number. The input array must not be modified.
 *
 * @example
 * sumSquares([1n, 2n, 3n]); // 6n
 * sumSquares([]); // 0n
 * sumSquares([-1n, -5n, 2n, -1n, -5n]); // -126n
 *
 * @param {bigint[]} numbers - The list of integers.
 * @returns {bigint} The sum of all the entries after the transformation.
 */
export function sumSquares(numbers) {
  return numbers.reduce((sum, value, index) => {
    if (index % 3 === 0) {
      return sum + value ** 2n;
    }
    if (index % 4 === 0) {
      return sum + value ** 3n;
    }
    return sum + value;
  }, 0n);
}
