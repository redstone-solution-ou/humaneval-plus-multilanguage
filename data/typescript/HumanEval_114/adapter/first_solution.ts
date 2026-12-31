/**
 * Given a non-empty array of integers `nums`, finds the minimum sum of any
 * non-empty contiguous sub-array of `nums`.
 *
 * @param nums - A non-empty array of integers.
 * @returns The minimum sum over all non-empty sub-arrays of `nums`.
 *
 * @example
 * minSubArraySum([2n, 3n, 4n, 1n, 2n, 4n]); // => 1n
 *
 * @example
 * minSubArraySum([-1n, -2n, -3n]); // => -6n
 */
export function minSubArraySum(nums: readonly bigint[]): bigint {
  let best = nums[0];
  let current = 0n;
  for (const num of nums) {
    // Minimum sum of a sub-array that ends at this element.
    current = current < 0n ? current + num : num;
    if (current < best) {
      best = current;
    }
  }
  return best;
}
