public static class Test
{
    public static void Check(int c, string fileName, string expected)
    {
        string result = Solution.FileNameCheck(fileName);
        if (!string.Equals(result, expected, StringComparison.Ordinal))
        {
            string shown = result is null ? "null" : $"\"{result}\"";
            throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
        }
    }
}
