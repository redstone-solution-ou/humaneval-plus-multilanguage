/**
 * Returns the greatest integer that is greater than zero and whose frequency
 * in the list is greater than or equal to the value of the integer itself.
 *
 * The frequency of an integer is the number of times it appears in the list.
 * If no such value exists, returns -1.
 *
 * @param lst - A non-empty list of positive integers.
 * @returns The greatest integer that satisfies the condition, or -1.
 *
 * @example
 * search([4, 1, 2, 2, 3, 1]); // 2
 * search([1, 2, 2, 3, 3, 3, 4, 4, 4]); // 3
 * search([5, 5, 4, 4, 4]); // -1
 */
export function search(lst: readonly number[]): number {
  const counts = new Map<number, number>();
  for (const value of lst) {
    counts.set(value, (counts.get(value) ?? 0) + 1);
  }

  let best = -1;
  for (const [value, count] of counts) {
    if (value > 0 && count >= value && value > best) {
      best = value;
    }
  }
  return best;
}
