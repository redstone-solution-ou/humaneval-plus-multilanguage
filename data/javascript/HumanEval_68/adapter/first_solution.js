/**
 * Given an array representing a branch of a tree that has non-negative integer
 * nodes, pluck one of the nodes and return it.
 *
 * The plucked node should be the node with the smallest even value.
 * If multiple nodes with the same smallest even value are found, return the
 * node that has the smallest index.
 *
 * The plucked node should be returned in an array, [smallestValue, itsIndex].
 * If there are no even values or the given array is empty, return [].
 *
 * Constraints:
 *   - 0 <= arr.length <= 10000
 *   - 0 <= arr[i]
 *
 * @param {number[]} arr - The non-negative integer values of the nodes.
 * @returns {number[]} The pair [smallestValue, itsIndex], or an empty array.
 *
 * @example
 * pluck([4, 2, 3]); // [2, 1]
 * // 2 is the smallest even value, and its smallest index is 1.
 *
 * @example
 * pluck([1, 2, 3]); // [2, 1]
 * // 2 is the smallest even value, and its smallest index is 1.
 *
 * @example
 * pluck([]); // []
 *
 * @example
 * pluck([5, 0, 3, 0, 4, 2]); // [0, 1]
 * // 0 is the smallest even value, but there are two zeros, so we choose
 * // the first zero, which has the smallest index.
 */
export function pluck(arr) {
  let bestIndex = -1;
  for (let i = 0; i < arr.length; i++) {
    if (arr[i] % 2 === 0 && (bestIndex === -1 || arr[i] < arr[bestIndex])) {
      bestIndex = i;
    }
  }
  return bestIndex === -1 ? [] : [arr[bestIndex], bestIndex];
}
