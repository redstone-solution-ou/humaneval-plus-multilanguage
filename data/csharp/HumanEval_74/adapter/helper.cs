static void Check(int c, List<string> lst1, List<string> lst2, List<string> expected)
{
    List<string> result = Solution.TotalMatch(lst1, lst2);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}

static string Show(List<string> list)
{
    return list is null
        ? "null"
        : "[" + string.Join(", ", list.Select(s => s is null ? "null" : "\"" + s + "\"")) + "]";
}
