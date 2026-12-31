static string Show(List<string> items)
{
    return items is null ? "null" : "[" + string.Join(", ", items.Select(s => s is null ? "null" : "\"" + s + "\"")) + "]";
}

static void Check(int c, List<string> lst, List<string> expected)
{
    List<string> result = Solution.OddCount(lst);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}
