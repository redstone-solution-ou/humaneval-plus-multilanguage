/**
 * Returns `true` if all numbers in `numbers` are strictly below `threshold`,
 * and `false` otherwise.
 *
 * @example
 * belowThreshold([1, 2, 4, 10], 100); // true
 *
 * @example
 * belowThreshold([1, 20, 4, 10], 5); // false
 */
export function belowThreshold(numbers: readonly number[], threshold: number): boolean {
  return numbers.every((n) => n < threshold);
}
