static void Check(int c, string text, string[] expected)
{
    List<string> result = Solution.AllPrefixes(text);
    if (result is null || !result.SequenceEqual(expected, StringComparer.Ordinal))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}

static string Show(IEnumerable<string> items)
{
    return items is null
        ? "null"
        : "[" + string.Join(", ", items.Select(s => s is null ? "null" : "\"" + s + "\"")) + "]";
}
