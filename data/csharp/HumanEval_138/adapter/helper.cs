public static class Test
{
    public static void Check(int c, long n, bool expected)
    {
        bool result = Solution.IsEqualToSumEven(n);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
