/**
 * Returns `true` if the elements of the array are monotonically increasing or
 * monotonically decreasing, and `false` otherwise.
 *
 * Equal neighboring elements are allowed in both directions, and an empty array
 * is monotonic.
 *
 * @example
 * monotonic([1, 2, 4, 20]); // true
 *
 * @example
 * monotonic([1, 20, 4, 10]); // false
 *
 * @example
 * monotonic([4, 1, 0, -10]); // true
 */
export function monotonic(numbers: readonly number[]): boolean {
  let increasing = true;
  let decreasing = true;
  for (let i = 1; i < numbers.length; i++) {
    const previous = numbers[i - 1]!;
    const current = numbers[i]!;
    if (current < previous) {
      increasing = false;
    }
    if (current > previous) {
      decreasing = false;
    }
  }
  return increasing || decreasing;
}
