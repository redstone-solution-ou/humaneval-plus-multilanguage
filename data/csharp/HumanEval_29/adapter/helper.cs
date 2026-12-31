static void Check(int c, List<string> strings, string prefix, List<string> expected)
{
    List<string> result = Solution.FilterByPrefix(strings, prefix);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}

static string Show(List<string> items)
{
    return items is null
        ? "null"
        : "[" + string.Join(", ", items.Select(s => s is null ? "null" : "\"" + s + "\"")) + "]";
}
