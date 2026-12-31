/**
 * Returns the median of the elements in a non-empty array of numbers.
 *
 * The elements can be in any order. When the array has an even number of
 * elements, the median is the mean of the two middle values.
 *
 * @example
 * median([3, 1, 2, 4, 5]); // 3
 *
 * @example
 * median([-10, 4, 6, 1000, 10, 20]); // 8
 */
export function median(numbers: readonly number[]): number {
  const sorted = [...numbers].sort((a, b) => a - b);
  const middle = Math.floor(sorted.length / 2);
  if (sorted.length % 2 === 1) {
    return sorted[middle]!;
  }
  return (sorted[middle - 1]! + sorted[middle]!) / 2;
}
