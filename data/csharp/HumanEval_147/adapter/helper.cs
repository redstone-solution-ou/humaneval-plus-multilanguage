static class Test
{
    public static void Check(int c, long n, long expected)
    {
        long result = Solution.GetMaxTriples(n);
        if (result != expected)
        {
            throw new Exception($"case {c}: GetMaxTriples({n}) returned {result}, expected {expected}");
        }
    }
}
