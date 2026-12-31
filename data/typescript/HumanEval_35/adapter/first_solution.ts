/**
 * Returns the maximum element of a non-empty array.
 *
 * @example
 * maxElement([1, 2, 3]); // 3
 *
 * @example
 * maxElement([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10]); // 123
 */
export function maxElement(numbers: readonly number[]): number {
  return numbers.reduce((max, value) => (value > max ? value : max));
}
