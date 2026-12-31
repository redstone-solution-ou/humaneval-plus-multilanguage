public class Solution {

    /**
     * Returns the minimum sum of any non-empty contiguous sub-array of {@code nums}.
     *
     * <p>Examples:
     * <pre>{@code
     * minSubArraySum(new long[] {2, 3, 4, 1, 2, 4}) == 1
     * minSubArraySum(new long[] {-1, -2, -3}) == -6
     * }</pre>
     *
     * @param nums a non-empty array of integers
     * @return the minimum sum of a non-empty sub-array
     */
    public static long minSubArraySum(long[] nums) {
        long best = nums[0];
        long current = nums[0];
        for (int i = 1; i < nums.length; i++) {
            current = Math.min(nums[i], current + nums[i]);
            best = Math.min(best, current);
        }
        return best;
    }
}
