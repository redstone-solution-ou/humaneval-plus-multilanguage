/**
 * Checks whether two distinct elements of an array of integers (elements at
 * two different positions) sum to zero.
 *
 * @param {number[]} numbers - The integers to search.
 * @returns {boolean} `true` if such a pair exists, and `false` otherwise.
 *
 * @example
 * pairsSumToZero([1, 3, 5, 0]); // false
 * pairsSumToZero([1, 3, -2, 1]); // false
 * pairsSumToZero([1, 2, 3, 7]); // false
 * pairsSumToZero([2, 4, -5, 3, 5, 7]); // true
 * pairsSumToZero([1]); // false
 */
export function pairsSumToZero(numbers) {
  const seen = new Set();
  for (const n of numbers) {
    // Set treats 0 and -0 as the same value.
    if (seen.has(-n)) {
      return true;
    }
    seen.add(n);
  }
  return false;
}
