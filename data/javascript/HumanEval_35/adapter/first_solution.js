/**
 * Returns the maximum element in the array.
 *
 * @param {number[]} numbers - A non-empty array of numbers.
 * @returns {number} The largest number in the array.
 *
 * @example
 * maxElement([1, 2, 3]); // 3
 *
 * @example
 * maxElement([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10]); // 123
 */
export function maxElement(numbers) {
  let max = numbers[0];
  for (const value of numbers) {
    if (value > max) {
      max = value;
    }
  }
  return max;
}
