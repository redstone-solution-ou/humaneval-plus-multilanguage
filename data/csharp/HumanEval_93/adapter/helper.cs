static class Test
{
    public static void Check(int c, string message, string expected)
    {
        string actual = Solution.Encode(message);
        if (!string.Equals(actual, expected, StringComparison.Ordinal))
        {
            string shown = actual is null ? "null" : $"\"{actual}\"";
            throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
        }
    }
}
