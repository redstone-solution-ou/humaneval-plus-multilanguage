static void Check(int c, long n, System.Numerics.BigInteger expected)
{
    System.Numerics.BigInteger result = Solution.Fib4(n);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
