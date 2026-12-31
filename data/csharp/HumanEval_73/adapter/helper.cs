public static class Test
{
    public static void Check(int c, long[] arr, long expected)
    {
        long result = Solution.SmallestChange(arr);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
