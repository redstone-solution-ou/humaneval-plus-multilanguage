public static class Test
{
    public static void Check(int c, string s, long expected)
    {
        long result = Solution.DigitSum(s);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
