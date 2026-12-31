static class Test
{
    static string Show(List<string> items)
    {
        return items is null
            ? "null"
            : "[" + string.Join(", ", items.Select(s => s is null ? "null" : "\"" + s + "\"")) + "]";
    }

    public static void Check(int c, string parenString, List<string> expected)
    {
        List<string> result = Solution.SeparateParenGroups(parenString);
        if (result is null || !result.SequenceEqual(expected))
        {
            throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
        }
    }
}
