static class Test
{
    public static void Check(int c, long n, long p, long expected)
    {
        long result = Solution.ModP(n, p);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
