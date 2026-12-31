static void Check(int c, long n, long expected)
{
    long result = Solution.Fib(n);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
