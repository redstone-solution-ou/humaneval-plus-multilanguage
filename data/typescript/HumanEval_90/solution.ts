/**
 * Returns the second smallest distinct value of an array of integers, or
 * `null` if there is no such value.
 *
 * The input array is not modified.
 *
 * @example
 * nextSmallest([1, 2, 3, 4, 5]); // 2
 * nextSmallest([5, 1, 4, 3, 2]); // 2
 * nextSmallest([]); // null
 * nextSmallest([1, 1]); // null
 */
export function nextSmallest(numbers: readonly number[]): number | null {
  let smallest: number | null = null;
  let second: number | null = null;
  for (const value of numbers) {
    if (smallest === null || value < smallest) {
      second = smallest;
      smallest = value;
    } else if (value > smallest && (second === null || value < second)) {
      second = value;
    }
  }
  return second;
}
