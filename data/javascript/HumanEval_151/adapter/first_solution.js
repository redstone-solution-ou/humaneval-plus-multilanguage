/**
 * Returns the sum of the squares of the odd numbers in the array.
 * Numbers that are negative or not integers are ignored.
 *
 * If the array is empty, returns 0.
 *
 * @example
 * doubleTheDifference([1, 3, 2, 0]); // 1 + 9 + 0 + 0 = 10
 * doubleTheDifference([-1, -2, 0]); // 0
 * doubleTheDifference([9, -2]); // 81
 * doubleTheDifference([0]); // 0
 *
 * @param {number[]} numbers
 * @returns {number}
 */
export function doubleTheDifference(numbers) {
  let sum = 0;
  for (const n of numbers) {
    if (Number.isInteger(n) && n > 0 && n % 2 === 1) {
      sum += n * n;
    }
  }
  return sum;
}
