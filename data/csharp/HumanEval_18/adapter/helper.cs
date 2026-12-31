public static class Test
{
    public static void Check(int c, string text, string substring, long expected)
    {
        long result = Solution.HowManyTimes(text, substring);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
