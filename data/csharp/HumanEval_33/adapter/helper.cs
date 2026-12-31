static string Show(List<long> values)
{
    return values is null ? "null" : "[" + string.Join(", ", values) + "]";
}

static void Check(int c, List<long> l, List<long> expected)
{
    List<long> result = Solution.SortThird(l);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}
