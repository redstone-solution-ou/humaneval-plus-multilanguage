static void Check(int c, long n, System.Numerics.BigInteger expected)
{
    System.Numerics.BigInteger result = Solution.FibFib(n);
    if (result != expected)
    {
        throw new Exception($"case {c}: FibFib({n}) returned {result}, expected {expected}");
    }
}
