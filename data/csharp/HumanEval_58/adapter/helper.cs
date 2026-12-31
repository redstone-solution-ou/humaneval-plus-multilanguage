static void Check(int c, List<long> l1, List<long> l2, List<long> expected)
{
    List<long> result = Solution.Common(l1, l2);
    if (result is null || !result.SequenceEqual(expected))
    {
        throw new Exception($"case {c}: got {Show(result)}, expected {Show(expected)}");
    }
}

static string Show(List<long> values)
{
    return values is null ? "null" : "[" + string.Join(", ", values) + "]";
}
