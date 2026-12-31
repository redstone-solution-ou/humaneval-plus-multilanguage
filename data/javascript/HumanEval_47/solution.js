/**
 * Returns the median of the elements in the array `numbers`.
 *
 * The array is not necessarily sorted. When it has an even number of
 * elements, the median is the mean of the two middle elements.
 *
 * @param {number[]} numbers - a non-empty array of numbers
 * @returns {number} the median of the elements
 *
 * @example
 * median([3, 1, 2, 4, 5]); // 3
 *
 * @example
 * median([-10, 4, 6, 1000, 10, 20]); // 8
 */
export function median(numbers) {
  const sorted = [...numbers].sort((a, b) => a - b);
  const middle = Math.floor(sorted.length / 2);
  if (sorted.length % 2 === 1) {
    return sorted[middle];
  }
  return (sorted[middle - 1] + sorted[middle]) / 2;
}
