static class Test
{
    public static void Check(int c, string brackets, bool expected)
    {
        bool result = Solution.CorrectBracketing(brackets);
        if (result != expected)
        {
            throw new Exception($"case {c}: got {result}, expected {expected}");
        }
    }
}
