/**
 * Returns whether the given numbers are sorted in ascending order.
 *
 * A number may appear at most twice: if the list has more than one duplicate
 * of the same number, the result is `false`. You may assume that the list
 * contains only non-negative integers.
 *
 * @example
 * isSorted([5]); // => true
 * isSorted([1, 2, 3, 4, 5]); // => true
 * isSorted([1, 3, 2, 4, 5]); // => false
 * isSorted([1, 2, 3, 4, 5, 6]); // => true
 * isSorted([1, 2, 3, 4, 5, 6, 7]); // => true
 * isSorted([1, 3, 2, 4, 5, 6, 7]); // => false
 * isSorted([1, 2, 2, 3, 3, 4]); // => true
 * isSorted([1, 2, 2, 2, 3, 4]); // => false
 */
export function isSorted(numbers: readonly number[]): boolean {
  // In a sorted list, equal numbers are adjacent, so a third occurrence
  // always equals the number two positions before it.
  return numbers.every(
    (value, i) =>
      (i < 1 || numbers[i - 1]! <= value) &&
      (i < 2 || numbers[i - 2]! !== value),
  );
}
