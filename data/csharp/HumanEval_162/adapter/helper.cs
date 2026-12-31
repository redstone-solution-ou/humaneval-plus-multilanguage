static string Show(string? value) => value is null ? "null" : $"\"{value}\"";

static void Check(int c, string text, string? expected)
{
    string? result = Solution.StringToMd5(text);
    if (!string.Equals(result, expected, StringComparison.Ordinal))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}
