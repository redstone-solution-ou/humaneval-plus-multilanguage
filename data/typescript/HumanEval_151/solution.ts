/**
 * Given an array of numbers, returns the sum of the squares of the numbers
 * in the array that are odd. Numbers that are negative or not integers are
 * ignored.
 *
 * An integer of the array is a `bigint`, and a `number` is a floating-point
 * value: it is not an integer, even when it has no fractional part (`1.0`),
 * so it is always ignored.
 *
 * If the input array is empty, returns 0n.
 *
 * @example
 * doubleTheDifference([1n, 3n, 2n, 0n]); // 1n + 9n + 0n + 0n = 10n
 * doubleTheDifference([-1n, -2n, 0n]); // 0n
 * doubleTheDifference([9n, -2n]); // 81n
 * doubleTheDifference([0n]); // 0n
 * doubleTheDifference([1.0, 3.5, 5n]); // 25n
 */
export function doubleTheDifference(numbers: readonly (number | bigint)[]): bigint {
  let sum = 0n;
  for (const x of numbers) {
    if (typeof x === "bigint" && x > 0n && x % 2n === 1n) {
      sum += x * x;
    }
  }
  return sum;
}
