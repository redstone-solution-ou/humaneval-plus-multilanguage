/**
 * Applies a linear transform to a list of numbers (of at least two elements),
 * such that the smallest number becomes 0 and the largest becomes 1.
 *
 * @example
 * rescaleToUnit([1.0, 2.0, 3.0, 4.0, 5.0]); // [0, 0.25, 0.5, 0.75, 1]
 */
export function rescaleToUnit(numbers: readonly number[]): number[] {
  const min = Math.min(...numbers);
  const max = Math.max(...numbers);
  const range = max - min;
  return numbers.map((x) => (x - min) / range);
}
