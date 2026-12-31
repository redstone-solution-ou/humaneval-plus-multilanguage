static void Check(int c, List<string> strings, string? expected)
{
    string? result = Solution.Longest(strings);
    if (!string.Equals(result, expected, StringComparison.Ordinal))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}

static string Show(string? value)
{
    return value is null ? "null" : "\"" + value + "\"";
}
