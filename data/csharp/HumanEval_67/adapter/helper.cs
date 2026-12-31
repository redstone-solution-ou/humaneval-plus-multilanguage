public static class Test
{
    public static void Check(int c, string s, long n, long expected)
    {
        long result = Solution.FruitDistribution(s, n);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
