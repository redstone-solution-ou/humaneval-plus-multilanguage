/**
 * Given an array representing a branch of a tree that has non-negative integer
 * nodes, pluck one of the nodes and return it.
 *
 * The plucked node should be the node with the smallest even value.
 * If multiple nodes with the same smallest even value are found, return the
 * node that has the smallest index.
 *
 * The plucked node should be returned in an array, `[smallestValue, itsIndex]`.
 * If there are no even values or the given array is empty, return `[]`.
 *
 * Constraints:
 * - `0 <= arr.length <= 10000`
 * - every node value is a non-negative integer
 *
 * @param arr - The node values of the branch. The array is not modified.
 * @returns `[smallestValue, itsIndex]`, or `[]` if there is no even value.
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
 * // 0 is the smallest even value, but there are two zeros,
 * // so we choose the first zero, which has the smallest index.
 */
export function pluck(arr: readonly number[]): number[] {
  let smallest = Infinity;
  let smallestIndex = -1;
  arr.forEach((value, index) => {
    if (value % 2 === 0 && value < smallest) {
      smallest = value;
      smallestIndex = index;
    }
  });
  return smallestIndex === -1 ? [] : [smallest, smallestIndex];
}
