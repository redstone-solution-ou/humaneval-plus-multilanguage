/**
 * Given a non-empty array of integers `arr` and an integer `k`, returns
 * the sum of the elements with at most two digits from the first `k`
 * elements of `arr`. The sign of a negative number does not count as a digit.
 *
 * Constraints:
 *   1. 1 <= arr.length <= 100
 *   2. 1 <= k <= arr.length
 *
 * @example
 * addElements([111, 21, 3, 4000, 5, 6, 7, 8, 9], 4); // 24 (sum of 21 + 3)
 *
 * @param {number[]} arr
 * @param {number} k
 * @returns {number}
 */
export function addElements(arr, k) {
  return arr
    .slice(0, k)
    .filter((x) => Math.abs(x) < 100)
    .reduce((sum, x) => sum + x, 0);
}
