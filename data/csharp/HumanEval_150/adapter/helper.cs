public static partial class Test
{
    static void Check(int c, long n, long x, long y, long expected)
    {
        long result = Solution.XOrY(n, x, y);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
