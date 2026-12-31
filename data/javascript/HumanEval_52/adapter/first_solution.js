/**
 * Checks whether all the numbers in an array are strictly below a threshold.
 *
 * @param {number[]} numbers
 * @param {number} threshold
 * @returns {boolean} `true` if every number is below `threshold`, `false` otherwise
 *
 * @example
 * belowThreshold([1, 2, 4, 10], 100); // => true
 *
 * @example
 * belowThreshold([1, 20, 4, 10], 5); // => false
 */
export function belowThreshold(numbers, threshold) {
  return numbers.every((x) => x < threshold);
}
