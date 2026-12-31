public static class Test
{
    public static void Check(int c, long a, long b, long expected)
    {
        long result = Solution.GreatestCommonDivisor(a, b);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
