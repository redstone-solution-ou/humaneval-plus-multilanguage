/**
 * Given an array `arr` of integers and a non-negative integer `k`, returns an
 * array of length `k` with the `k` largest numbers of `arr`, sorted in
 * ascending order.
 *
 * Notes:
 * - The length of `arr` is in the range [1, 1000].
 * - The elements of `arr` are in the range [-1000, 1000].
 * - 0 <= k <= arr.length
 *
 * @example
 * maximum([-3, -4, 5], 3); // [-4, -3, 5]
 *
 * @example
 * maximum([4, -4, 4], 2); // [4, 4]
 *
 * @example
 * maximum([-3, 2, 1, 2, -1, -2, 1], 1); // [2]
 *
 * @param {number[]} arr
 * @param {number} k
 * @returns {number[]}
 */
export function maximum(arr, k) {
  const sorted = [...arr].sort((a, b) => a - b);
  return sorted.slice(sorted.length - k);
}
