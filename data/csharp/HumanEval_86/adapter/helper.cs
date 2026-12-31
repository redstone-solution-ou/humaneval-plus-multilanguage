static class Test
{
    public static void Check(int c, string s, string expected)
    {
        string result = Solution.AntiShuffle(s);
        if (!string.Equals(result, expected, StringComparison.Ordinal))
        {
            string shown = result is null ? "null" : $"\"{result}\"";
            throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
        }
    }
}
