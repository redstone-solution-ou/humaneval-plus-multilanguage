static void Check(int c, long n, long expected)
{
    long result = Solution.PrimeFib(n);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
