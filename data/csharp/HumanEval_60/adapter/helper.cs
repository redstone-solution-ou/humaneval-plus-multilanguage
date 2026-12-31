public static partial class Test
{
    static void Check(int c, long n, long expected)
    {
        long result = Solution.SumToN(n);
        if (result != expected)
        {
            throw new Exception($"case {c}: SumToN({n}) returned {result}, expected {expected}");
        }
    }
}
