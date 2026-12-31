/**
 * Checks whether three elements at distinct positions in a list of integers
 * sum to zero.
 *
 * The same value may be used more than once if it occurs more than once in
 * the list.
 *
 * @param numbers - The integers to search.
 * @returns `true` if there are three such elements, and `false` otherwise.
 *
 * @example
 * triplesSumToZero([1, 3, 5, 0]); // false
 * triplesSumToZero([1, 3, -2, 1]); // true
 * triplesSumToZero([1, 2, 3, 7]); // false
 * triplesSumToZero([2, 4, -5, 3, 9, 7]); // true
 * triplesSumToZero([1]); // false
 */
export function triplesSumToZero(numbers: readonly number[]): boolean {
  const sorted = [...numbers].sort((a, b) => a - b);
  for (let i = 0; i < sorted.length - 2; i++) {
    let low = i + 1;
    let high = sorted.length - 1;
    while (low < high) {
      const sum = sorted[i] + sorted[low] + sorted[high];
      if (sum === 0) {
        return true;
      }
      if (sum < 0) {
        low++;
      } else {
        high--;
      }
    }
  }
  return false;
}
