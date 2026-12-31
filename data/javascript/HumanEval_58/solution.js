/**
 * Returns the unique elements that two arrays have in common, sorted in
 * ascending numeric order.
 *
 * @example
 * common([1, 4, 3, 34, 653, 2, 5], [5, 7, 1, 5, 9, 653, 121]); // [1, 5, 653]
 * common([5, 3, 2, 8], [3, 2]); // [2, 3]
 *
 * @param {number[]} l1 - The first array of integers.
 * @param {number[]} l2 - The second array of integers.
 * @returns {number[]} A new sorted array of the unique common elements.
 */
export function common(l1, l2) {
  const other = new Set(l2);
  return [...new Set(l1)].filter((x) => other.has(x)).sort((a, b) => a - b);
}
