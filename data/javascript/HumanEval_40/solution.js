/**
 * Checks whether three elements at distinct positions in the array sum to zero.
 *
 * @param {number[]} numbers - An array of integers.
 * @returns {boolean} `true` if there are three distinct elements (at different
 *   indices) in the array that sum to zero, and `false` otherwise.
 *
 * @example
 * triplesSumToZero([1, 3, 5, 0]); // false
 * triplesSumToZero([1, 3, -2, 1]); // true
 * triplesSumToZero([1, 2, 3, 7]); // false
 * triplesSumToZero([2, 4, -5, 3, 9, 7]); // true
 * triplesSumToZero([1]); // false
 */
export function triplesSumToZero(numbers) {
  for (let i = 0; i < numbers.length; i++) {
    for (let j = i + 1; j < numbers.length; j++) {
      for (let k = j + 1; k < numbers.length; k++) {
        if (numbers[i] + numbers[j] + numbers[k] === 0) {
          return true;
        }
      }
    }
  }
  return false;
}
