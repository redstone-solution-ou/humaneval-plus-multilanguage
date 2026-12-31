static class Test
{
    public static void Check(int c, string a, string b, string expected)
    {
        string result = Solution.StringXor(a, b);
        if (!string.Equals(result, expected, StringComparison.Ordinal))
        {
            string shown = result is null ? "null" : $"\"{result}\"";
            throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
        }
    }
}
