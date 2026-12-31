static class Test
{
    static string Show(List<string> items)
    {
        return items is null
            ? "null"
            : "[" + string.Join(", ", items.Select(s => s is null ? "null" : "\"" + s + "\"")) + "]";
    }

    public static void Check(int c, List<string> strings, string substring, List<string> expected)
    {
        List<string> result = Solution.FilterBySubstring(strings, substring);
        if (result is null || !result.SequenceEqual(expected, StringComparer.Ordinal))
        {
            throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
        }
    }
}
