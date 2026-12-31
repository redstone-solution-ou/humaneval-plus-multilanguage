static class Test
{
    public static void Check(int c, long number, string expected)
    {
        string result = Solution.IntToMiniRoman(number);
        if (!string.Equals(result, expected, StringComparison.Ordinal))
        {
            string shown = result is null ? "null" : $"\"{result}\"";
            throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
        }
    }
}
