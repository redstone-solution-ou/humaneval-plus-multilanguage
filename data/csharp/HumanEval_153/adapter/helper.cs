static class Test
{
    public static void Check(int c, string className, List<string> extensions, string expected)
    {
        string result = Solution.StrongestExtension(className, extensions);
        if (!string.Equals(result, expected, StringComparison.Ordinal))
        {
            string shown = result is null ? "null" : $"\"{result}\"";
            throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
        }
    }
}
