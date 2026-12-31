/**
 * For a given array of input numbers, calculates the Mean Absolute Deviation
 * around the mean of this dataset.
 *
 * Mean Absolute Deviation is the average absolute difference between each
 * element and a centerpoint (the mean in this case):
 *
 *     MAD = average | x - mean(x) |
 *
 * @param {number[]} numbers
 * @returns {number}
 *
 * @example
 * meanAbsoluteDeviation([1.0, 2.0, 3.0, 4.0]); // 1.0
 */
export function meanAbsoluteDeviation(numbers) {
  const mean = average(numbers);
  return average(numbers.map((x) => Math.abs(x - mean)));
}

function average(values) {
  return values.reduce((sum, x) => sum + x, 0) / values.length;
}
