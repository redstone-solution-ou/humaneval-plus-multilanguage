/**
 * Returns the unique elements that are common to both arrays, sorted in
 * ascending order.
 *
 * @example
 * common([1, 4, 3, 34, 653, 2, 5], [5, 7, 1, 5, 9, 653, 121]); // [1, 5, 653]
 * common([5, 3, 2, 8], [3, 2]); // [2, 3]
 */
export function common(l1: number[], l2: number[]): number[] {
  const other = new Set(l2);
  const shared = new Set(l1.filter((x) => other.has(x)));
  return [...shared].sort((a, b) => a - b);
}
