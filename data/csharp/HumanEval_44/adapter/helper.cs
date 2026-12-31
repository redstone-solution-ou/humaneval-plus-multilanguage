public static class Test
{
    public static void Check(int c, long x, long toBase, string expected)
    {
        string result = Solution.ChangeBase(x, toBase);
        if (!string.Equals(result, expected, StringComparison.Ordinal))
        {
            string shown = result is null ? "null" : $"\"{result}\"";
            throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
        }
    }
}
