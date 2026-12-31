static void Check(int c, long[] nums, long expected)
{
    long result = Solution.MinSubArraySum(nums);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
