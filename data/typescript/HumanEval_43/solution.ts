/**
 * Checks whether two elements at different positions in a list of integers
 * sum to zero.
 *
 * @param numbers - The integers to search.
 * @returns `true` if there are two distinct elements (elements at different
 * positions) in the list that sum to zero, and `false` otherwise.
 *
 * @example
 * pairsSumToZero([1, 3, 5, 0]); // false
 * pairsSumToZero([1, 3, -2, 1]); // false
 * pairsSumToZero([1, 2, 3, 7]); // false
 * pairsSumToZero([2, 4, -5, 3, 5, 7]); // true
 * pairsSumToZero([1]); // false
 */
export function pairsSumToZero(numbers: readonly number[]): boolean {
  const seen = new Set<number>();
  for (const value of numbers) {
    if (seen.has(-value)) {
      return true;
    }
    seen.add(value);
  }
  return false;
}
