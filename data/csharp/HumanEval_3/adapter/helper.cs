static class Test
{
    public static void Check(int c, long[] operations, bool expected)
    {
        bool result = Solution.BelowZero(operations);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
