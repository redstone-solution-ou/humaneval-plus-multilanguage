public static class Test
{
    public static void Check(int c, string s, bool expected)
    {
        bool result = Solution.IsHappy(s);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
