/**
 * From an array of integers, removes all elements that occur more than once.
 * Keeps the order of the remaining elements the same as in the input.
 *
 * @example
 * removeDuplicates([1, 2, 3, 2, 4]); // [1, 3, 4]
 */
export function removeDuplicates(numbers: readonly number[]): number[] {
  const counts = new Map<number, number>();
  for (const n of numbers) {
    counts.set(n, (counts.get(n) ?? 0) + 1);
  }
  return numbers.filter((n) => counts.get(n) === 1);
}
