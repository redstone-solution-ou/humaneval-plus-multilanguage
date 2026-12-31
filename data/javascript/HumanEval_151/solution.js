/**
 * Returns the sum of the squares of the odd numbers in the array.
 * Numbers that are negative or not integers are ignored.
 *
 * The integers of the array are BigInt values, and the other numbers are
 * number values: a number value is never an integer, even when it has no
 * fractional part (1.0 is ignored, 1n is not). The sum is a BigInt.
 *
 * If the array is empty, returns 0n.
 *
 * @example
 * doubleTheDifference([1n, 3n, 2n, 0n]); // 1 + 9 + 0 + 0 = 10n
 * doubleTheDifference([-1n, -2n, 0n]); // 0n
 * doubleTheDifference([9n, -2n]); // 81n
 * doubleTheDifference([0n]); // 0n
 *
 * @param {(bigint | number)[]} numbers
 * @returns {bigint}
 */
export function doubleTheDifference(numbers) {
  let sum = 0n;
  for (const n of numbers) {
    if (typeof n === "bigint" && n > 0n && n % 2n === 1n) {
      sum += n * n;
    }
  }
  return sum;
}
