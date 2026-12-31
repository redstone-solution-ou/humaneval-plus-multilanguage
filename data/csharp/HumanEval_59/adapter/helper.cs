static class Test
{
    public static void Check(int c, long n, long expected)
    {
        long result = Solution.LargestPrimeFactor(n);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
