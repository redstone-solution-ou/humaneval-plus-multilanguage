/**
 * Checks whether any two numbers in the given array are closer to each other
 * than the given threshold.
 *
 * @param {number[]} numbers
 * @param {number} threshold
 * @returns {boolean}
 *
 * @example
 * hasCloseElements([1.0, 2.0, 3.0], 0.5); // false
 * @example
 * hasCloseElements([1.0, 2.8, 3.0, 4.0, 5.0, 2.0], 0.3); // true
 */
export function hasCloseElements(numbers, threshold) {
  for (let i = 0; i < numbers.length; i++) {
    for (let j = i + 1; j < numbers.length; j++) {
      if (Math.abs(numbers[i] - numbers[j]) < threshold) {
        return true;
      }
    }
  }
  return false;
}
