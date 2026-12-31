/**
 * Returns only the positive numbers of the array, in their original order.
 *
 * @example
 * getPositive([-1, 2, -4, 5, 6]); // [2, 5, 6]
 *
 * @example
 * getPositive([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10]); // [5, 3, 2, 3, 9, 123, 1]
 */
export function getPositive(numbers: readonly number[]): number[] {
  return numbers.filter((x) => x > 0);
}
