static void Check(int c, long a, long b, long expected)
{
    long result = Solution.Multiply(a, b);
    if (result != expected)
    {
        throw new Exception($"case {c}: got {result}, expected {expected}");
    }
}
