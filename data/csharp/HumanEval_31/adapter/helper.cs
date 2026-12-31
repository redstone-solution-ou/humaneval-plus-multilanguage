static class Test
{
    public static void Check(int c, long n, bool expected)
    {
        bool result = Solution.IsPrime(n);
        if (result != expected)
        {
            throw new Exception($"case {c}: IsPrime({n}) returned {result}, expected {expected}");
        }
    }
}
