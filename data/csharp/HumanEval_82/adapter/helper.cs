public static class Test
{
    public static void Check(int c, string text, bool expected)
    {
        bool result = Solution.PrimeLength(text);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
