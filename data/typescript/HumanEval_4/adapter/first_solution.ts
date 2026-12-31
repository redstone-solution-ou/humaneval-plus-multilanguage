/**
 * For a given list of input numbers, calculates the Mean Absolute Deviation
 * around the mean of this dataset.
 *
 * Mean Absolute Deviation is the average absolute difference between each
 * element and a centerpoint (the mean in this case):
 * MAD = average | x - x_mean |
 *
 * @example
 * meanAbsoluteDeviation([1.0, 2.0, 3.0, 4.0]); // 1.0
 */
export function meanAbsoluteDeviation(numbers: readonly number[]): number {
  const mean = average(numbers);
  return average(numbers.map((x) => Math.abs(x - mean)));
}

function average(values: readonly number[]): number {
  return values.reduce((sum, x) => sum + x, 0) / values.length;
}
