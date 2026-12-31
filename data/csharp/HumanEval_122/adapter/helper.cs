public static class Test
{
    public static void Check(int c, long[] arr, long k, long expected)
    {
        long result = Solution.AddElements(arr, k);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
