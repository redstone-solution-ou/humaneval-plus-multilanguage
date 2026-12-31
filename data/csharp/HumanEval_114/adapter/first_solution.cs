public static class Solution
{
    /// <summary>
    /// Given an array of integers <paramref name="nums"/>, finds the minimum sum of any
    /// non-empty sub-array of <paramref name="nums"/>.
    /// </summary>
    /// <param name="nums">A non-empty array of integers.</param>
    /// <returns>The minimum sum of any non-empty sub-array.</returns>
    /// <example>
    /// <code>
    /// MinSubArraySum([2, 3, 4, 1, 2, 4]) == 1
    /// MinSubArraySum([-1, -2, -3]) == -6
    /// </code>
    /// </example>
    public static long MinSubArraySum(long[] nums)
    {
        long current = nums[0];
        long best = nums[0];
        for (int i = 1; i < nums.Length; i++)
        {
            current = Math.Min(nums[i], current + nums[i]);
            best = Math.Min(best, current);
        }
        return best;
    }
}
