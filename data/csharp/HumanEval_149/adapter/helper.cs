static string Show(List<string> items)
{
    return items is null
        ? "null"
        : "[" + string.Join(", ", items.Select(item => item is null ? "null" : "\"" + item + "\"")) + "]";
}

static void Check(int c, List<string> words, List<string> expected)
{
    List<string> result = Solution.SortedListSum(words);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}
