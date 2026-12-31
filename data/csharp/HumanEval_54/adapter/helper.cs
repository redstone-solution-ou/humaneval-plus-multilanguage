static class Test
{
    public static void Check(int c, string s0, string s1, bool expected)
    {
        bool result = Solution.SameChars(s0, s1);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
