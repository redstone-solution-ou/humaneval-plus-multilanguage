/**
 * Given an array of numbers, returns the sum of the squares of the numbers
 * in the array that are odd. Numbers that are negative or not integers are
 * ignored.
 *
 * If the input array is empty, returns 0.
 *
 * @example
 * doubleTheDifference([1, 3, 2, 0]); // 1 + 9 + 0 + 0 = 10
 * doubleTheDifference([-1, -2, 0]); // 0
 * doubleTheDifference([9, -2]); // 81
 * doubleTheDifference([0]); // 0
 */
export function doubleTheDifference(numbers: readonly number[]): number {
  let sum = 0;
  for (const x of numbers) {
    if (Number.isInteger(x) && x > 0 && x % 2 === 1) {
      sum += x * x;
    }
  }
  return sum;
}
