static void Check(int c, IReadOnlyList<string> strings, string expected)
{
    string result = Solution.MatchParens(strings);
    if (!string.Equals(result, expected, StringComparison.Ordinal))
    {
        string shown = result is null ? "null" : $"\"{result}\"";
        throw new Exception($"case {c}: got {shown}, expected \"{expected}\"");
    }
}
