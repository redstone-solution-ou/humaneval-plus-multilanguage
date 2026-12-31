/**
 * Given a non-empty array of integers `nums`, find the minimum sum of any
 * non-empty subarray (contiguous run of elements) of `nums`.
 *
 * The integers are BigInts, because they may be outside the safe integer
 * range of a number.
 *
 * @example
 * minSubArraySum([2n, 3n, 4n, 1n, 2n, 4n]); // => 1n
 * minSubArraySum([-1n, -2n, -3n]); // => -6n
 *
 * @param {bigint[]} nums
 * @returns {bigint}
 */
export function minSubArraySum(nums) {
  let best = nums[0];
  let current = nums[0];
  for (let i = 1; i < nums.length; i++) {
    // Extend the previous subarray only when its sum lowers the total.
    current = current < 0n ? current + nums[i] : nums[i];
    if (current < best) {
      best = current;
    }
  }
  return best;
}
