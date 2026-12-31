/**
 * Given an array `arr` of integers and a non-negative integer `k`, returns an
 * array of length `k` with the `k` largest numbers in `arr`, sorted in
 * ascending order.
 *
 * Notes:
 * - The length of the array is in the range [1, 1000].
 * - The elements of the array are in the range [-1000, 1000].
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
 */
export function maximum(arr: number[], k: number): number[] {
  const sorted = [...arr].sort((a, b) => a - b);
  return sorted.slice(sorted.length - k);
}
