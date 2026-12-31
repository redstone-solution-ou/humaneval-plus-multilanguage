static class Test
{
    public static void Check(int c, long[] nums, long expected)
    {
        string input = string.Join(", ", nums);
        long result = Solution.SpecialFilter(nums);
        if (result != expected)
        {
            throw new Exception($"case {c}: SpecialFilter([{input}]) returned {result}, expected {expected}");
        }
    }
}
