/**
 * From an array of integers, remove all elements that occur more than once.
 * Keep the order of the remaining elements the same as in the input.
 *
 * @example
 * removeDuplicates([1, 2, 3, 2, 4]); // [1, 3, 4]
 *
 * @param {number[]} numbers
 * @returns {number[]}
 */
export function removeDuplicates(numbers) {
  const counts = new Map();
  for (const n of numbers) {
    counts.set(n, (counts.get(n) ?? 0) + 1);
  }
  return numbers.filter((n) => counts.get(n) === 1);
}
